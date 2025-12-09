-- liquibase formatted sql
-- changeset HALODB:1764329097255 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_orgentity_x_study_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_orgentity_x_study_con.sql:null:8535eb1441501977dbe27a5ed718c402b3368b86:create

create unique index halodb.gom_orgentity_x_study_con on
    halodb.gom_orgentity_x_study (
        oxs_orgentityid,
        oxs_studyid,
        org_revision,
        entity_id
    );

