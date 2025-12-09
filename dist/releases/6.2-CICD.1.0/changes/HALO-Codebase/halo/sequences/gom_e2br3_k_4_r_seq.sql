-- liquibase formatted sql
-- changeset HALO:1764328916031 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_k_4_r_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_k_4_r_seq.sql:null:265630425bb27af5ee1f316427e60624421bb291:create

create sequence halo.gom_e2br3_k_4_r_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

