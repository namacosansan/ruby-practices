# frozen_string_literal: true

class RegularList
  COL_SIZE = 3

  def display_regular_list(files)
    arranged_data = arrange_files(files)
    arranged_data.each { |line| puts line }
  end

  private

  def arrange_files(files)
    slice_size = calculate_slice_size(files)
    slices = create_slices(files, slice_size)
    transposed = transpose_slices(slices)
    max_length = max_file_length(files)
    padding(transposed, max_length)
  end

  def padding(transposed, max_length)
    transposed.map do |row|
      row.map { |file| file.to_s.ljust(max_length) }.join(' ')
    end
  end

  def calculate_slice_size(files)
    (files.size / COL_SIZE.to_f).ceil
  end

  def create_slices(files, slice_size)
    slices = files.each_slice(slice_size).to_a
    max_length = slices.map(&:length).max
    slices.each { |slice| slice.fill(nil, slice.length...max_length) }
    slices
  end

  def transpose_slices(slices)
    slices.transpose
  end

  def max_file_length(files)
    files.map { |file| display_length(file) }.max
  end

  def display_length(str)
    str.chars.sum { |char| char.bytesize > 1 ? 2 : 1 }
  end
end
