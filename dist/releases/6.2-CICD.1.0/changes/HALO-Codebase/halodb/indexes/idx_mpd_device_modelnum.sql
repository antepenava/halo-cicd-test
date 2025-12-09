-- liquibase formatted sql
-- changeset HALODB:1764329219960 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_modelnum.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_modelnum.sql:null:a645ac236045b27724ec09ccb2199c2f2e365b0e:create

create index halodb.idx_mpd_device_modelnum on
    halodb.mpd_device (
        model_num
    );

