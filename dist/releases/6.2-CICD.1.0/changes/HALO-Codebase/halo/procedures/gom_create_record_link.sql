-- liquibase formatted sql
-- changeset HALO:1764246468153 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_record_link.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_record_link.sql:null:fc41d678603f293e20e7da0e17d29a1d10176c20:create

create or replace procedure halo.gom_create_record_link (
    p_master_id        number,
    p_linked_master_id number,
    p_link_type_id     number,
    p_revision         number default null,
    p_linked_revision  number default null,
    p_reason           varchar2
) is
    v_revision        number;
    v_linked_revision number;
begin
    if p_revision is null then
        select
            gpm.revision
        into v_revision
        from
            gom_process_master gpm
        where
                gpm.master_id = p_master_id
            and gpm.current_revision = 1;

    end if;

    if p_linked_revision is null then
        select
            gpm.revision
        into v_linked_revision
        from
            gom_process_master gpm
        where
                gpm.master_id = p_linked_master_id
            and gpm.current_revision = 1;

    end if;

    insert into gom_process_master_linked_records (
        id,
        master_id,
        linked_master_id,
        link_type_id,
        reason,
        revision,
        last_modified_date,
        entity_id,
        linked_revision
    ) values ( halo.gom_process_master_linked_records_seq.nextval,
               p_master_id,
               p_linked_master_id,
               p_link_type_id,
               p_reason,
               nvl(p_revision, v_revision),
               current_timestamp,
               nvl(
                   sys_context('halo_ctx', 'HALO_ENTITY_ID'),
                   0
               ),
               nvl(p_linked_revision, v_linked_revision) );

exception
    when others then
        halo_db_logger.write_log('GOM_CREATE_RECORD_LINK',
                                 null,
                                 null,
                                 'GOM_CREATE_RECORD_LINK',
                                 0,
                                 'Record link creation failed with error: '
                                 || substr(sqlerrm, 1, 1000));

        raise;
end;
/

