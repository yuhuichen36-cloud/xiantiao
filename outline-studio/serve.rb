#!/usr/bin/env ruby
# frozen_string_literal: true
# 线廓 — 本地服务（本机 + 局域网可打开）

require "webrick"
require "socket"

PORT = (ARGV[0] || "5180").to_i
ROOT = File.expand_path(__dir__)

def lan_ips
  Socket.ip_address_list
        .select { |a| a.ipv4? && !a.ipv4_loopback? }
        .map(&:ip_address)
        .uniq
end

server = WEBrick::HTTPServer.new(
  Port: PORT,
  BindAddress: "0.0.0.0",
  DocumentRoot: ROOT,
  AccessLog: [],
  Logger: WEBrick::Log.new($stderr, WEBrick::Log::INFO)
)

puts ""
puts "  线廓 Outline Studio"
puts "  ---------------------------------"
puts "  本机打开:    http://127.0.0.1:#{PORT}/"
lan_ips.each do |ip|
  puts "  同 Wi-Fi:    http://#{ip}:#{PORT}/"
end
puts "  ---------------------------------"
puts "  不要把 localhost 发给别人。Ctrl+C 停止。"
puts ""

trap("INT") { server.shutdown }
trap("TERM") { server.shutdown }
server.start
