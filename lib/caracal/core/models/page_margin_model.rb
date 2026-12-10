require 'caracal/core/models/margin_model'


module Caracal
  module Core
    module Models

      # This class handles options passed to the page_margins
      # method.
      #
      class PageMarginModel < MarginModel

        #-------------------------------------------------------------
        # Configuration
        #-------------------------------------------------------------

        # constants
        const_set(:DEFAULT_MARGIN_HEADER, 720)  # units in twips
        const_set(:DEFAULT_MARGIN_FOOTER, 720)  # units in twips

        # accessors
        attr_reader :margin_header
        attr_reader :margin_footer


        # initialization
        def initialize(options={}, &block)
          @margin_header = DEFAULT_MARGIN_HEADER
          @margin_footer = DEFAULT_MARGIN_FOOTER

          super options, &block
        end


        #-------------------------------------------------------------
        # Public Methods
        #-------------------------------------------------------------

        #=============== SETTERS ==============================

        # integers
        [:header, :footer].each do |m|
          define_method "#{ m }" do |value|
            instance_variable_set("@margin_#{ m }", value.to_i)
          end
        end


        #=============== VALIDATION ==============================

        def valid?
          dims = [:header, :footer]
          super && dims.map { |d| send("margin_#{ d }") }.all? { |d| d >= 0 }
        end


        #-------------------------------------------------------------
        # Private Instance Methods
        #-------------------------------------------------------------
        private

        def option_keys
          super + [:header, :footer]
        end

      end

    end
  end
end
