-- liquibase formatted sql
-- changeset HALO:1764328924937 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_device_case_cleanup_list_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_device_case_cleanup_list_pk.sql:null:ece4527be6f827703aa230488ee50d5aafcf0bfc:create

create sequence halo.seq_gom_device_case_cleanup_list_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

