-- liquibase formatted sql
-- changeset HALO:1764328950757 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_tmp_src_xml.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_tmp_src_xml.sql:null:1703dacc9ff6fe93c31625fe02ec42e7ac9ce35d:create

create sequence halo.seq_tmp_src_xml minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

