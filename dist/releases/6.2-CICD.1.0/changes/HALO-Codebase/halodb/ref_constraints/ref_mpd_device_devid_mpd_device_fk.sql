-- liquibase formatted sql
-- changeset HALODB:1764329636255 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_device_devid_mpd_device_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_device_devid_mpd_device_fk.sql:null:702a621e6bb963ae39d999aa9e7b28926629a480:create

alter table halodb.mpd_device_devid
    add constraint ref_mpd_device_devid_mpd_device_fk
        foreign key ( mpd_device_id )
            references halodb.mpd_device ( mpd_device_id )
        enable;

