-- liquibase formatted sql
-- changeset HALO:1764328921497 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_adr_safety_report_rfi_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_adr_safety_report_rfi_pk.sql:null:4477e74759e0baaad02d993aca155af232b1ddee:create

create sequence halo.seq_adr_safety_report_rfi_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

