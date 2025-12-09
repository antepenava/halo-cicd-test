-- liquibase formatted sql
-- changeset HALO:1764243450074 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_mimetype.sql
-- sqlcl_snapshot src/database/halo/functions/get_mimetype.sql:null:fbdfb7e65793b1f68ec7b64d1f02b214e18275e4:create

create or replace function halo.get_mimetype (
    p_filename in varchar2
) return varchar2 is
   /*
   Version 1 13-Apr-2023
   */
    v_extension varchar2(50);
    v_mimetype  varchar2(200);
    type strlist is
        table of varchar2(100) index by varchar2(20);
    p           strlist;
begin
    v_extension := upper(substr(p_filename,
                                (instr(p_filename, '.', -1, 1) + 1),
                                length(p_filename)));

    begin
        p('TTF') := 'font/ttf';
        p('TXT') := 'text/plain';
        p('VSD') := 'application/vnd.visio';
        p('WAV') := 'audio/wav';
        p('WEBA') := 'audio/webm';
        p('WEBM') := 'video/webm';
        p('WEBP') := 'image/webp';
        p('WOFF') := 'font/woff';
        p('WOFF2') := 'font/woff2';
        p('XHTML') := 'application/xhtml+xml';
        p('XLS') := 'application/vnd.ms-excel';
        p('XLSX') := 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
        p('XML') := 'application/xml ';
        p('XUL') := 'application/vnd.mozilla.xul+xml';
        p('ZIP') := 'application/zip';
        p('3GP') := 'audio/video container';
        p('3G2') := 'audio/video container';
        p('GIF') := 'image/gif';
        p('HTM') := 'text/html ';
        p('HTML') := 'text/html';
        p('GZ') := 'application/gzip';
        p('ICO') := 'image/vnd.microsoft.icon';
        p('ICS') := 'text/calendar';
        p('JAR') := 'application/java-archive';
        p('JPEG') := 'image/jpeg';
        p('AZW') := 'application/vnd.amazon.ebook';
        p('JSON') := 'application/json';
        p('JSONLD') := 'application/ld+json';
        p('JPG') := 'image/jpeg';
        p('JS') := 'text/javascript (Specifications: HTML and RFC 9239)';
        p('MID') := 'audio/midi audio/x-midi';
        p('MIDI') := 'audio/midi audio/x-midi';
        p('MJS') := 'text/javascript';
        p('MP3') := 'audio/mpeg';
        p('BMP') := 'image/bmp';
        p('BIN') := 'application/octet-stream';
        p('MP4') := 'video/mp4';
        p('MPEG') := 'video/mpeg';
        p('MPKG') := 'application/vnd.apple.installer+xml';
        p('ODP') := 'application/vnd.oasis.opendocument.presentation';
        p('ODS') := 'application/vnd.oasis.opendocument.spreadsheet';
        p('ODT') := 'application/vnd.oasis.opendocument.text';
        p('OGA') := 'audio/ogg';
        p('OGV') := 'video/ogg';
        p('OGX') := 'application/ogg';
        p('BZ2') := 'application/x-bzip2';
        p('BZ') := 'application/x-bzip';
        p('CDA') := 'application/x-cdf';
        p('CSH') := 'application/x-csh';
        p('CSS') := 'text/css';
        p('CSV') := 'text/csv';
        p('DOC') := 'application/msword';
        p('OPUS') := 'audio/opus';
        p('SWF') := 'application/x-shockwave-flash';
        p('OTF') := 'font/otf';
        p('PNG') := 'image/png';
        p('PDF') := 'application/pdf';
        p('PHP') := 'application/x-httpd-php';
        p('PPT') := 'application/vnd.ms-powerpoint';
        p('PPTX') := 'application/vnd.openxmlformats-officedocument.presentationml.presentation';
        p('RAR') := 'application/vnd.rar';
        p('RTF') := 'application/rtf';
        p('SH') := 'application/x-sh';
        p('SVG') := 'image/svg+xml';
        p('TAR') := 'application/x-tar';
        p('TIF') := 'image/tiff';
        p('TIFF') := 'image/tiff';
        p('TS') := 'video/mp2t';
        p('7Z') := 'application/x-7z-compressed';
        p('ABW') := 'application/x-abiword';
        p('AAC') := 'audio/aac';
        p('ARC') := 'application/x-freearc';
        p('AVIF') := 'image/avif';
        p('AVI') := 'video/x-msvideo';
        p('DOCX') := 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
        p('EPUB') := 'application/epub+zip';
        p('EOT') := 'application/vnd.ms-fontobject';
        if p.exists(upper(v_extension)) then
            v_mimetype := p(upper(v_extension));
        else
            v_mimetype := 'application/octet-stream';
        end if;

    end;

    return v_mimetype;
end get_mimetype;
/

