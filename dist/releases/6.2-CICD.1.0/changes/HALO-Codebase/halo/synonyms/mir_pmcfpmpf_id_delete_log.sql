-- liquibase formatted sql
-- changeset HALO:1764328991986 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_pmcfpmpf_id_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_pmcfpmpf_id_delete_log.sql:null:0267c6febd207a26ca8a6952e9c1bcbda87ebcfe:create

create or replace editionable synonym halo.mir_pmcfpmpf_id_delete_log for halodb.vw_mir_pmcfpmpf_id_delete_log;

