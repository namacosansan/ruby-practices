#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative 'option'
require_relative 'ls'

options = Option.new.parse(ARGV)
Ls.new.main(options)
