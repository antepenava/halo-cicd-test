-- liquibase formatted sql
-- changeset HALO:1764328964925 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_nb_num.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_nb_num.sql:null:2fc0b3740c1c41fffe02a9bc5786e06b8324b8fd:create

create or replace editionable synonym halo.gom_dev_nb_num for halodb.vw_gom_dev_nb_num;

