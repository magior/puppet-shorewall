# Compatibility shim for legacy stdlib validate_string() usage.
Puppet::Functions.create_function(:validate_string) do
  dispatch :validate do
    repeated_param 'Any', :values
  end

  def validate(*values)
    if values.empty?
      raise Puppet::ParseError, 'validate_string(): wrong number of arguments (0; must be > 0)'
    end

    values.each do |entry|
      unless entry.is_a?(String)
        raise Puppet::ParseError, "validate_string(): '#{entry.inspect}' is not a String"
      end
    end

    true
  end
end
