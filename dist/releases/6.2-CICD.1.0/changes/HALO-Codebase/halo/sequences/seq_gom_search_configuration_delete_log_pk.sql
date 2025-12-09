-- liquibase formatted sql
-- changeset HALO:1764328932155 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_search_configuration_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_search_configuration_delete_log_pk.sql:null:eac2b2f8ea4796dabdd4e35ceadd5d96b7ca541a:create

create sequence halo.seq_gom_search_configuration_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

