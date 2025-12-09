-- liquibase formatted sql
-- changeset HALO:1764328922661 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_adr_import_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_adr_import_log_pk.sql:null:40281c7ebb98d8791f06cd9dd81ba634059eb701:create

create sequence halo.seq_gom_adr_import_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

