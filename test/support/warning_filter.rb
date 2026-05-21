IGNORED_WARNINGS = [
  /assigned but unused variable/,
  /circular require considered harmful/,
  /method redefined; discarding old/,
  %r{/gems/json-ld-preloaded/},
  %r{/gems/sparql/},
  %r{/gems/sxp/},
  %r{/gems/hamster/}
]

module WarningFilter
  def warn(msg, **kwargs)
    return if IGNORED_WARNINGS.any? { |r| r.match?(msg) }
    super
  end
end

Warning.extend(WarningFilter)