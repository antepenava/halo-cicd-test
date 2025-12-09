-- liquibase formatted sql
-- changeset HALO:1764328989083 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_ukab_id_num.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_ukab_id_num.sql:null:d3d13169bacfc07417fb90418d1b0e813d59922e:create

create or replace editionable synonym halo.mir_dev_ukab_id_num for halodb.vw_mir_dev_ukab_id_num;

