-- liquibase formatted sql
-- changeset HALO:1764328927944 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_h_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_h_delete_log_pk.sql:null:cdf64bceea90422409037acebea11cea6fbe643d:create

create sequence halo.seq_gom_e2br3_h_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

