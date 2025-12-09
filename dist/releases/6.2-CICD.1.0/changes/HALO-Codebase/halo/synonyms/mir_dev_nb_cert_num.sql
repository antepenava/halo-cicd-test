-- liquibase formatted sql
-- changeset HALO:1764328988674 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_nb_cert_num.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_nb_cert_num.sql:null:9e654459c463153dd3f067a8c986a53039e225b9:create

create or replace editionable synonym halo.mir_dev_nb_cert_num for halodb.vw_mir_dev_nb_cert_num;

