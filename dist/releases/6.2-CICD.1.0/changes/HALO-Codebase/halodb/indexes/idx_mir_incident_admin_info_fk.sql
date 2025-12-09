-- liquibase formatted sql
-- changeset HALODB:1764329210113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_admin_info_fk.sql:null:ba07437a2d82f69ddfbfef646ee3032631a06fd7:create

create index halodb.idx_mir_incident_admin_info_fk on
    halodb.mir_incident (
        mir_admin_info_id
    );

