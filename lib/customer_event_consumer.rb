require "bunny"
require "json"

class CustomerEventConsumer
  QUEUE_NAME = "order_events".freeze

  def self.run
    puts "Consumer START"

    conn = Bunny.new(host: "localhost")
    conn.start

    ch = conn.create_channel
    queue = ch.queue(QUEUE_NAME, durable: true)

    puts "Listening on #{QUEUE_NAME}..."

    queue.subscribe(manual_ack: true, block: true) do |delivery_info, properties, payload|
      puts "RECIBIDO: #{payload}"

      begin
        data = JSON.parse(payload)

        if data["event"] == "order.created"
          customer = Customer.find(data["customer_id"])
          customer.increment!(:orders_count)
          puts "#{customer.name} → orders_count: #{customer.orders_count}"
        end

        ch.ack(delivery_info.delivery_tag)

      rescue => e
        puts "Error procesando mensaje: #{e.message}"
        ch.nack(delivery_info.delivery_tag)
      end
    end

  rescue => e
    puts "Fatal error: #{e.message}"
    sleep 5
    retry
  end
end
