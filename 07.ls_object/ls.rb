# frozen_string_literal: true

require_relative 'file_entries'
require_relative 'regular_list'
require_relative 'detailed_list'

class Ls
  def main(options)
    entries = FileEntries.new
    files = options['a'] ? entries.a_option_fetch_all_entries : Dir.glob('*')
    files = entries.r_option_reverse_files(files) if options['r']

    if options['l']
      DetailedList.new.l_option_display_detailed_list(files)
    else
      RegularList.new.display_regular_list(files)
    end
  end
end
