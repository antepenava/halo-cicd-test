-- liquibase formatted sql
-- changeset HALO:1764328931191 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_x_product_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_x_product_pk.sql:null:e038ace423faf80126fe5d51f599d6d58b669db0:create

create sequence halo.seq_gom_process_master_x_product_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

