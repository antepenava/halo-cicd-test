-- liquibase formatted sql
-- changeset HALO:1764328927874 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_h_5_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_h_5_r_delete_log_pk.sql:null:bc463db9072805697a9e00fa5d5c919348089bff:create

create sequence halo.seq_gom_e2br3_h_5_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

