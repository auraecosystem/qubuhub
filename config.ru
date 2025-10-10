require_relative "config/environment"

use Rack::Runtime
use Rack::ContentLength
require 'rack/deflater'
use Rack::Deflater
require 'rack/protection'
use Rack::Protection::FrameOptions
use Rack::Protection::XSSHeader
use Rack::Protection::StrictTransport
require 'rack/commonlogger'
use Rack::CommonLogger, Rails.logger
use Rack::ShowExceptions unless Rails.env.production?
require 'rack/cache'
use Rack::Cache,
  verbose: false,
  metastore: "file:tmp/cache/rack/meta",
  entitystore: "file:tmp/cache/rack/body"

run Rails.application
