# frozen_string_literal: true

class FileEntries
  def a_option_fetch_all_entries
    Dir.entries('.').sort
  end

  def r_option_reverse_files(files)
    files.reverse
  end
end
