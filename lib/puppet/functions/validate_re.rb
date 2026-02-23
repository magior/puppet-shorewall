# Compatibility shim for legacy stdlib validate_re() usage.
Puppet::Functions.create_function(:validate_re) do
  dispatch :validate do
    param 'Any', :value
    param 'Variant[String, Array[String]]', :regex
    optional_param 'String', :message
  end

  def validate(value, regex, message = nil)
    patterns = Array(regex).map { |entry| Regexp.new(entry) }
    values = value.is_a?(Array) ? value : [value]

    values.each do |entry|
      text = entry.to_s
      next if patterns.any? { |pattern| pattern.match(text) }

      raise Puppet::ParseError, (message || "validate_re(): '#{text}' does not match provided pattern(s)")
    end

    true
  end
end
