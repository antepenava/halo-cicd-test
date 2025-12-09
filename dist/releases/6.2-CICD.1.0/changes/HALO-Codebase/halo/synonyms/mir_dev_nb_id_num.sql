-- liquibase formatted sql
-- changeset HALO:1764328988812 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_nb_id_num.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_nb_id_num.sql:null:f728976162c201b478ab857cfa196dd38ac8e148:create

create or replace editionable synonym halo.mir_dev_nb_id_num for halodb.vw_mir_dev_nb_id_num;

