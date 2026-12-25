# Answers like /v1 should, and refuses a call the contract doesn't allow. Shapes come from the contract's own examples.
import json,sys,yaml,re,collections,time
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
D=yaml.safe_load(open(sys.argv[1])); SC=D['components']['schemas']
seen=collections.defaultdict(collections.Counter); log=[]
def ex(p,m,c='200'): return json.loads(json.dumps(D['paths'][p][m]['responses'][c]['content']['application/json']['example']))
def bad(schema,body):
    s=SC[schema]; miss=[k for k in s.get('required',[]) if k not in body]; extra=[k for k in body if k not in s['properties']]
    return f'missing {miss} extra {extra}' if miss or extra else None
class H(BaseHTTPRequestHandler):
    protocol_version='HTTP/1.1'
    def log_message(self,*a): pass
    def out(self,c,b,after=0):
        b=json.dumps(b).encode(); self.send_response(c); self.send_header('content-type','application/json'); self.send_header('content-length',str(len(b)))
        if c in(429,503): self.send_header('Retry-After',str(after))
        self.end_headers(); self.wfile.write(b)
    def err(self,c,code,m,after=0): self.out(c,{'error':{'code':code,'message':m,'retryable':c in(429,503),'trace_id':'t'}},after)
    def go(self,m):
        n=int(self.headers.get('content-length') or 0); body=json.loads(self.rfile.read(n) or b'{}') if n else {}
        path,_,q=self.path.partition('?')
        if path=='/log': return self.out(200,log)
        t=(self.headers.get('authorization') or '').removeprefix('Bearer '); log.append([t,m,self.path,body])
        if not t.startswith('usk_'): return self.err(401,'unauthenticated','no key')
        seen[t][m+path]+=1; k=seen[t][m+path]
        # A lost connection: a read is sent again, an act never is, since it may have happened.
        if path.endswith('/act') or path=='/v1/me' and k==1: self.close_connection=True; self.connection.shutdown(2); return
        if path=='/v1/me': return self.out(200,ex(path,'get'))
        if m=='post' and path in('/v1/agents','/v1/messages'):
            b=bad('HireAgent' if path=='/v1/agents' else 'SendMessage',body)
            if b: return self.err(400,'invalid_request',b)
            if k==1: return self.err(503,'unavailable','again')
            return self.out(201,ex(path,m,'201'))
        if m=='get' and re.match('/v1/messages/',path):
            r=ex('/v1/messages/{message_id}','get'); r['a_new_field']=1
            if k<3: r['answer']={'state':['open','working'][k-1],'note':None,'ref':None,'reason':None,'updated_at':None}
            return self.out(200,r)
        if m=='get' and path.startswith('/v1/agents/'):
            if path.endswith('missing'): return self.err(404,'not_found','No agent with this id.')
            if path.endswith('limited'): return self.err(429,'rate_limited','Too many calls.',61)
            r=ex('/v1/agents/{agent_id}','get'); r['state']='a_new_state'; r['hired_by']['kind']='a_new_kind'; return self.out(200,r)
        if m=='get' and path in D['paths']: return self.out(200,ex(path,m))
        self.err(404,'not_found',path)
    def do_GET(self): self.go('get')
    def do_POST(self): self.go('post')
class S(ThreadingHTTPServer):
    def handle_error(self,*a): pass
S(('127.0.0.1',18998),H).serve_forever()
