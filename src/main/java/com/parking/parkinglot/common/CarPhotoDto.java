package com.parking.parkinglot.common;

public class CarPhotoDto {
    private Long id;
    private String filename;
    private String fileType;
    private byte[] filecontent;

    public String getFileType() {
        return fileType;
    }

    public byte[] getFilecontent() {
        return filecontent;
    }

    public Long getId() {
        return id;
    }

    public String getFilename() {
        return filename;
    }



    public CarPhotoDto(Long id, byte[] filecontent, String fileType, String filename) {
        this.id = id;
        this.filecontent = filecontent;
        this.fileType = fileType;
        this.filename = filename;
    }


}
