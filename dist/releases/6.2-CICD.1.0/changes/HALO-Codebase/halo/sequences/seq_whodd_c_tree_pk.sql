-- liquibase formatted sql
-- changeset HALO:1764328956545 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_tree_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_tree_pk.sql:null:23fd19be352e61cb1a232ad449e98c7572a4c129:create

create sequence halo.seq_whodd_c_tree_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
noorder nocycle nokeep noscale global;

