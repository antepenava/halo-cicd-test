-- liquibase formatted sql
-- changeset HALO:1764246455916 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_add_tag.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_add_tag.sql:null:88953b59d90997dfdbaae4156b04ffc8dae2698d:create

create or replace procedure halo.gom_add_tag (
    p_master_id in number,
    p_tag_name  in number
) is
begin
    halo_db_logger.write_log('Core',
                             'HALO',
                             null,
                             'GOM_ADD_TAG',
                             1,
                             'Adding tag: '
                             || p_tag_name
                             || ' to Master ID: '
                             || to_char(p_master_id));

    gom_add_keywords(
        p_master_id   => p_master_id,
        p_keyword     => p_tag_name,
        p_context     => 'TAG',
        p_confidence  => null,
        p_update      => 1,
        p_score       => 0,
        p_modified_by => 'Automatic tag'
    );

end;
/

