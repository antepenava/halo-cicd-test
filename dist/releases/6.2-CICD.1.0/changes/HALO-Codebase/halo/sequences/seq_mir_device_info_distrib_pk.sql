-- liquibase formatted sql
-- changeset HALO:1764328940948 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_info_distrib_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_info_distrib_pk.sql:null:738643e6e25e345894aa141a952d322ed3662fbf:create

create sequence halo.seq_mir_device_info_distrib_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

