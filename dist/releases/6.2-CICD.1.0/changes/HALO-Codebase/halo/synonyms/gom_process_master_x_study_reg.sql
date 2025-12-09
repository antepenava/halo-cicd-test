-- liquibase formatted sql
-- changeset HALO:1764328975331 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_x_study_reg.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_x_study_reg.sql:null:1f9a36d1e101b63844b24ccbe9173165d69b75e2:create

create or replace editionable synonym halo.gom_process_master_x_study_reg for halodb.vw_gom_process_master_x_study_reg;

