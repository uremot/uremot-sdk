#![allow(clippy::too_many_arguments, clippy::empty_docs)]
//! The Uremot API. Start with [`Uremot`].

pub mod apis;
pub mod models;
mod uremot;

pub use uremot::Uremot;
