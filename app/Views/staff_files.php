<?php if (($user['role'] ?? '') === 'staff'):
    $fileVi = current_language() === 'vi'; ?>
<div class="form-group span-2" style="min-width:0;margin:12px 0;white-space:normal">
  <label style="display:block">
    <strong><?= $fileVi ? 'Thêm tài liệu' : 'Add Document' ?></strong>
    <input type="file" class="form-control" style="height:auto;max-width:100%;margin:6px 0"
           name="staff_files[]" multiple accept=".pdf,.png,.jpg,.jpeg,.webp,.docx,.xlsx">
  </label>
  <small class="form-hint">
    <?= $fileVi ? 'Không bắt buộc. Tối đa 3 tệp, 4 MB/tệp.' : 'Optional. Up to 3 files, 4 MB each.' ?> PDF, PNG, JPG, WebP, DOCX, XLSX.
    <?php if (!empty($proposalFiles)): ?>
      <?= $fileVi ? 'Admin và đối tác được xem. Tệp sẽ chuyển sang hợp đồng khi duyệt. Khi gửi lại, hãy chọn lại tất cả tệp cần gửi.' : 'Shared with Admin and the partner. Files transfer to the approved contract. Reselect all required files when resubmitting.' ?>
    <?php else: ?>
      <?= $fileVi ? 'Tệp bổ sung chỉ dùng nội bộ, tách riêng khỏi PDF ký số.' : 'Internal supporting files, separate from the PDF for signing.' ?>
    <?php endif; ?>
  </small>
</div>
<?php endif; ?>
