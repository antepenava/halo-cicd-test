-- liquibase formatted sql
-- changeset HALO:1764328988947 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_ukab_cert_num.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_ukab_cert_num.sql:null:3710f6935a5e682f77bb7c86f63874485018ce24:create

create or replace editionable synonym halo.mir_dev_ukab_cert_num for halodb.vw_mir_dev_ukab_cert_num;

