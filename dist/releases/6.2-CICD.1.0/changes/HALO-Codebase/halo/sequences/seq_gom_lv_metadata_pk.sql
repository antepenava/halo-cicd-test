-- liquibase formatted sql
-- changeset HALO:1764328929040 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_lv_metadata_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_lv_metadata_pk.sql:null:fc8fdc6541bc79a15b91fbaff4067c61dbfe0551:create

create sequence halo.seq_gom_lv_metadata_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

