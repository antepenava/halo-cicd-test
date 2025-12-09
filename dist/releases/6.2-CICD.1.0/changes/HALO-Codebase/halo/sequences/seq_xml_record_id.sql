-- liquibase formatted sql
-- changeset HALO:1764328959150 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_xml_record_id.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_xml_record_id.sql:null:9e2bf1562f4410988df228ffd68d61a0b417ee61:create

create sequence halo.seq_xml_record_id minvalue 1 maxvalue 10000000 increment by 1 /* start with n */ nocache noorder nocycle nokeep noscale
global;

