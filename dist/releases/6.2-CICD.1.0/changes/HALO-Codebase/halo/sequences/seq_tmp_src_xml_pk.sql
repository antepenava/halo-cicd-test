-- liquibase formatted sql
-- changeset HALO:1764328950818 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_tmp_src_xml_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_tmp_src_xml_pk.sql:null:0b2a7a920cb1b60fb31f4e8f013961e2b5d83f63:create

create sequence halo.seq_tmp_src_xml_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

