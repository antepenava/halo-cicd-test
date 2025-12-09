-- liquibase formatted sql
-- changeset HALO:1764328924228 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_data_loader_staging_final_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_data_loader_staging_final_pk.sql:null:fb694388f9d5f8b814c4a4a6e3fb479c398e8880:create

create sequence halo.seq_gom_data_loader_staging_final_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

