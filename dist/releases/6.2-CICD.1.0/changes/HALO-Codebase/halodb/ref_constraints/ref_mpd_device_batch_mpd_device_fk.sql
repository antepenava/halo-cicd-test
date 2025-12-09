-- liquibase formatted sql
-- changeset HALODB:1764329636196 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_device_batch_mpd_device_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_device_batch_mpd_device_fk.sql:null:49aeb4e2f2c62eeb6e8622f8ba511e7faa8381a5:create

alter table halodb.mpd_device_batch
    add constraint ref_mpd_device_batch_mpd_device_fk
        foreign key ( mpd_device_id )
            references halodb.mpd_device ( mpd_device_id )
        enable;

