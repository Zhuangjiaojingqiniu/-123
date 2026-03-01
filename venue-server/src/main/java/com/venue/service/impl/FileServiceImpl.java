package com.venue.service.impl;

import com.venue.core.common.exception.ServiceException;
import com.venue.core.common.result.ResultCodeEnum;
import com.venue.service.FileService;
import com.venue.core.storage.service.StorageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

/**
 * @author wb
 */
@Service
public class FileServiceImpl implements FileService {

    @Autowired
    private StorageService storageService;

    @Override
    public String upload(MultipartFile multipartFile) {
        try {
            byte[] bytes = multipartFile.getBytes();
            String filename = multipartFile.getOriginalFilename();
            String contentType = multipartFile.getContentType();

            return storageService.upload(bytes, filename, contentType);
        } catch (IOException e) {
            throw new ServiceException(ResultCodeEnum.FILE_UPLOAD_FAIL);
        }

    }

    @Override
    public void download(String filePath) {
    }

}
