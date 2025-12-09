-- liquibase formatted sql
-- changeset HALO:1764246503786 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_pdf_annotations_insert.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_pdf_annotations_insert.sql:null:97b2ee0eaf68a527c947962bd874ecc155287a77:create

create or replace procedure halo.gom_pdf_annotations_insert (
    p_source            varchar2 default 'Metadata',
    p_metadata_id       number,
    p_master_id         number,
    p_revision          number,
    p_attachment_id     number,
    p_dataelement_name  varchar2,
    p_dataelement_value clob,
    p_lambda_json       clob default null
)
    /******************************************************************************************************************
	File Name     : GOM_PDF_ANNOTATIONS_INSERT
	Purpose       : To insert into GOM_PDF_ANNOTATIONS table
	Input         : 
	Change Log    : 1.0 Goran Kutlaca, 03-JUN-2024, Initial version
	******************************************************************************************************************/ is

    v_errorstring               varchar2(4000);
    l_master_id                 gom_pdf_annotations.master_id%type;
    l_revision                  gom_pdf_annotations.revision%type;
    l_object_store_ref_key      gom_pdf_annotations.object_store_ref_key%type;
    l_filename                  gom_pdf_annotations.filename%type;
    l_application_page          gom_pdf_annotations.application_page_id%type;
    l_annotation_color_r        gom_pdf_annotations.annotation_color_r%type;
    l_annotation_color_g        gom_pdf_annotations.annotation_color_g%type;
    l_annotation_color_b        gom_pdf_annotations.annotation_color_b%type;
    --
    l_metadata_exists_ind       number := 0;
    l_metadata_value_exists_ind number := 0;
    --
    l_annotation_count          number := 0;
    l_json_segment              varchar2(4000);

    function f_annotation_already_exists (
        p_source                 in varchar2,
        p_master_id              in number,
        p_revision               in number,
        p_object_store_ref_key   in varchar2,
        p_attachment_id          in number,
        p_annotation_string      in varchar2,
        p_annotation_color_r     in varchar2,
        p_annotation_color_g     in varchar2,
        p_annotation_color_b     in varchar2,
        p_annotation_page        in number,
        p_annotation_coordinates in varchar2,
        p_metadata_id            in number,
        p_application_page_id    in number,
        p_dataelement_name       in varchar2
    ) return boolean is
        l_id number;
    begin
        select
            max(id)
        into l_id
        from
            gom_pdf_annotations
        where
                master_id = p_master_id
            and revision = p_revision
            and source = p_source
            and object_store_ref_key = p_object_store_ref_key
            and dbms_lob.compare(annotation_string, p_annotation_string) = 0
            and nvl(annotation_color_r, 'NULL') = nvl(p_annotation_color_r, 'NULL')
            and nvl(annotation_color_g, 'NULL') = nvl(p_annotation_color_g, 'NULL')
            and nvl(annotation_color_b, 'NULL') = nvl(p_annotation_color_b, 'NULL')
            and nvl(annotation_coordinates, 'NULL') = nvl(p_annotation_coordinates, 'NULL')
            and ( ( p_source = 'Metadata'
                    and nvl(application_page_id, 0) = nvl(p_application_page_id, 0)
                    and nvl(metadata_id, 0) = nvl(p_metadata_id, 0)
                    and nvl(dataelement_name, 'NULL') = nvl(p_dataelement_name, 'NULL') )
                  or ( p_source = 'Lambda'
                       and attachment_id = p_attachment_id ) );

        if l_id is not null then
            return true;
        else
            return false;
        end if;
    end;

begin
    halo_db_logger.write_log('GOM_PDF_ANNOTATIONS_INSERT',
                             'HALO',
                             p_source,
                             'GOM_PDF_ANNOTATIONS_INSERT',
                             1,
                             'INCOMING Paramters: Source: '
                             || p_source
                             || ', Metadata ID: '
                             || to_char(p_metadata_id)
                             || ', Master ID: '
                             || to_char(p_master_id)
                             || ', Revision: '
                             || to_char(p_revision)
                             || ', Attachment ID: '
                             || to_char(p_attachment_id)
                             || ', Dataelement name: '
                             || p_dataelement_name
                             || ', Dataelement value: '
                             || dbms_lob.substr(p_dataelement_value, 100, 1));

    if p_source = 'Metadata' then
        if dbms_lob.substr(p_dataelement_value, 100, 1) not in ( 'missing', 'Missing', '(Validation Issue)', 'Validation issue', 'Validation error'
        ,
                                                                 'Invalid', '_' ) then
            select
                case
                    when p_dataelement_name like 'P1%_%'
                         or p_dataelement_name like 'P2%_%'
                         or p_dataelement_name like 'P3%_%'
                         or p_dataelement_name like 'P4%_%'
                         or p_dataelement_name like 'P5%_%'
                         or p_dataelement_name like 'P6%_%'
                         or p_dataelement_name like 'P7%_%'
                         or p_dataelement_name like 'P8%_%'
                         or p_dataelement_name like 'P9%_%' then
                        to_number(substr(p_dataelement_name,
                                         2,
                                         instr(p_dataelement_name, '_', 1, 1) - 2) default null on conversion error)
                    else
                        null
                end
            into l_application_page
            from
                dual;

            if p_dataelement_name like 'P600_%' -- Sender(s) and Case info, GOM_E2BR3_C
               or p_dataelement_name like 'P601_%' -- Reporter(s), GOM_E2BR3_C_2_R
                then
                l_annotation_color_r := '0.894118';
                l_annotation_color_g := '0.258824';
                l_annotation_color_b := '0.203922';
            elsif p_dataelement_name like 'P684_%' -- Patient, GOM_E2BR3_D
             then
                l_annotation_color_r := '0.305882';
                l_annotation_color_g := '0.490196';
                l_annotation_color_b := '0.913725';
            elsif p_dataelement_name like 'P683_%' -- Medical history, GOM_E2BR3_D (2), GOM_E2BR3_D_7_1_R
                  or p_dataelement_name like 'P669_%' -- Past drug history, GOM_E2BR3_D_8_R
            or p_dataelement_name like 'P672_%' -- Results of Tests and Procedures, GOM_E2BR3_F_R
             then
                l_annotation_color_r := '0';
                l_annotation_color_g := '1';
                l_annotation_color_b := '1';
            elsif p_dataelement_name like 'P681_%' -- Death, GOM_E2BR3_D, ali ne treba jer su tamo samo 2 itema, koja pocinju na P681_
                  or p_dataelement_name like 'P630_%' -- Narrative / Summary
                   then
                l_annotation_color_r := '0';
                l_annotation_color_g := '0';
                l_annotation_color_b := '0';
            elsif p_dataelement_name like 'P685_%' -- Parent
                  or p_dataelement_name like 'P675_%' -- Relevant Medical History of Parent
            or p_dataelement_name like 'P678_%' -- Relevant Past Drug History of Parent
             then
                l_annotation_color_r := '0';
                l_annotation_color_g := '0.478431';
                l_annotation_color_b := '0.231373';
            elsif p_dataelement_name like 'P640_%' -- Drug(s)
                  or p_dataelement_name like 'P620_%' -- Event(s)
            or p_dataelement_name like 'P641_%' -- Drug(s)-reaction(s) / Event(s) Matrix
             then
                l_annotation_color_r := '0.75';
                l_annotation_color_g := '0.5';
                l_annotation_color_b := '0';
            else
                l_annotation_color_r := '0.5';
                l_annotation_color_g := '0.5';
                l_annotation_color_b := '0.5';
            end if;

            for i in (
                select
                    id          as attachment_id,
                    object_store_ref_key,
                    filename,
                    'Is source' as metadata_status
                from
                    gom_attachment
                where
                        master_id = p_master_id
                    and revision = p_revision
                    and id = nvl(p_attachment_id, id)
            ) loop
                halo_db_logger.write_log('GOM_PDF_ANNOTATIONS_INSERT',
                                         'HALO',
                                         p_source,
                                         'GOM_PDF_ANNOTATIONS_INSERT',
                                         1,
                                         'Loop paramters: Attachment ID: '
                                         || to_char(i.attachment_id)
                                         || ', object_store_ref_key: '
                                         || i.object_store_ref_key
                                         || ', Filename: '
                                         || i.filename);

                if lower(i.filename) like '%.pdf' then
                    halo_db_logger.write_log('GOM_PDF_ANNOTATIONS_INSERT',
                                             'HALO',
                                             p_source,
                                             'GOM_PDF_ANNOTATIONS_INSERT',
                                             1,
                                             'Remaining insert paramters: ColorR: '
                                             || to_char(l_annotation_color_r)
                                             || ', ColorG: '
                                             || to_char(l_annotation_color_g)
                                             || ', ColorB: '
                                             || to_char(l_annotation_color_g)
                                             || ', Page: '
                                             || to_char(l_application_page));

                    insert into gom_pdf_annotations (
                        source,
                        master_id,
                        revision,
                        object_store_ref_key,
                        filename,
                        attachment_id,
                        annotation_string,
                        annotation_color_r,
                        annotation_color_g,
                        annotation_color_b,
                        annotation_page,
                        annotation_coordinates,
                        metadata_id,
                        metadata_status,
                        application_page_id,
                        dataelement_name
                    ) values ( p_source,
                               p_master_id,
                               p_revision,
                               i.object_store_ref_key,
                               i.filename,
                               i.attachment_id,
                               p_dataelement_value,
                               l_annotation_color_r,
                               l_annotation_color_g,
                               l_annotation_color_b,
                               null -- ANNOTATION_PAGE
                               ,
                               null -- ANNOTATION_COORDINATES
                               ,
                               p_metadata_id,
                               nvl(i.metadata_status, 'Is source - unknown document'),
                               l_application_page,
                               p_dataelement_name );

                end if;

            end loop;

        end if;

    elsif p_source = 'Lambda' then
        select
            master_id,
            revision,
            object_store_ref_key,
            filename
        into
            l_master_id,
            l_revision,
            l_object_store_ref_key,
            l_filename
        from
            gom_attachment
        where
            id = p_attachment_id;

        select
            regexp_count(
                replace(p_lambda_json, '\'),
                '{"page":'
            )
        into l_annotation_count
        from
            dual;

        for json_segment_number in 1..l_annotation_count loop
            -- json_segment_number is increased by 1 for { because JSON starts with additional { character 
            select
                dbms_lob.substr(p_lambda_json,
                                dbms_lob.instr(p_lambda_json, '}', 1, json_segment_number) -(dbms_lob.instr(p_lambda_json, '{', 1, json_segment_number
                                + 1)) + 1,
                                dbms_lob.instr(p_lambda_json, '{', 1, json_segment_number + 1))
            into l_json_segment
            from
                dual;

            l_json_segment := '{"body": "['
                              || l_json_segment
                              || ']"}';
            halo_db_logger.write_log('GOM_PDF_ANNOTATIONS_INSERT',
                                     'HALO',
                                     p_source,
                                     'GOM_PDF_ANNOTATIONS_INSERT',
                                     1,
                                     'json_segment_number loop parameters: Attachment ID: '
                                     || to_char(p_attachment_id)
                                     || ', Master ID: '
                                     || l_master_id
                                     || ', Revision: '
                                     || l_revision
                                     || ', object_store_ref_key: '
                                     || l_object_store_ref_key
                                     || ', AnnotCount: '
                                     || l_annotation_count
                                     || ', AnnotNo: '
                                     || json_segment_number
                                     || ', JSON segment: '
                                     || l_json_segment);

            -- Goes through the annotations from JSON and looks if those values already exist in the metadata table for that master id and revision
            for i in (
                select
                    jt.annotation_string,
                    jt.annotation_color_r,
                    jt.annotation_color_g,
                    jt.annotation_color_b,
                    jt.annotation_page,
                    nvl2(jt.coordinates, jt.coordinates
                                         || ', '
                                         || jt.coordinates2
                                         || ', '
                                         || jt.coordinates3
                                         || ', '
                                         || jt.coordinates4, null) as annotation_coordinates
                from
                    (
                        select
                            treat(l_json_segment as json) as jrow
                        from
                            dual
                    ) j,
                    json_table ( j.jrow.body, '$[*]'
                            columns (
                                annotation_string clob path '$.annotation',
                                annotation_color_r varchar2 ( 100 ) path '$.color[0]',
                                annotation_color_g varchar2 ( 100 ) path '$.color[1]',
                                annotation_color_b varchar2 ( 100 ) path '$.color[2]',
                                annotation_page number path '$.page',
                                coordinates varchar2 ( 100 ) path '$.coordinates[0]',
                                coordinates2 varchar2 ( 100 ) path '$.coordinates[1]',
                                coordinates3 varchar2 ( 100 ) path '$.coordinates[2]',
                                coordinates4 varchar2 ( 100 ) path '$.coordinates[3]'
                            )
                        )
                    jt
                where
                    jt.annotation_string is not null
            ) loop
                select
                    nvl(
                        max(1),
                        0
                    )
                into l_metadata_exists_ind
                from
                    gom_master_metadata
                where
                        master_id = l_master_id
                    and master_revision = l_revision;

                select
                    nvl(
                        max(1),
                        0
                    )
                into l_metadata_value_exists_ind
                from
                    gom_master_metadata
                where
                        master_id = l_master_id
                    and master_revision = l_revision
                    and dbms_lob.compare(dataelement_value, i.annotation_string) = 0;

                halo_db_logger.write_log('GOM_PDF_ANNOTATIONS_INSERT',
                                         'HALO',
                                         p_source,
                                         'GOM_PDF_ANNOTATIONS_INSERT',
                                         1,
                                         'Annotations loop parameters: Attachment ID: '
                                         || to_char(p_attachment_id)
                                         || ', Master ID: '
                                         || l_master_id
                                         || ', Revision: '
                                         || l_revision
                                         || ', object_store_ref_key: '
                                         || l_object_store_ref_key
                                         || ', Annotation: '
                                         || dbms_lob.substr(i.annotation_string, 100, 1)
                                         || ', ColorR: '
                                         || i.annotation_color_r
                                         || ', ColorG: '
                                         || i.annotation_color_g
                                         || ', ColorB: '
                                         || i.annotation_color_b
                                         || ', l_metadata_exists_ind: '
                                         || l_metadata_exists_ind
                                         || ', l_metadata_value_exists_ind: '
                                         || l_metadata_value_exists_ind);

                if l_metadata_value_exists_ind = 1 then
                    for j in (
                        select /*P_SOURCE
                                     , l_master_id as master_id
                                     , l_revision as revision
                                     , l_object_store_ref_key as object_store_ref_key
                                     , l_filename as filename
                                     , P_ATTACHMENT_ID as ATTACHMENT_ID
                                     , i.annotation_string
                                     , i.annotation_color_r
                                     , i.annotation_color_g
                                     , i.annotation_color_b
                                     , i.annotation_page
                                     , i.annotation_coordinates
                                     ,*/
                            id  as metadata_id
                                     --, 'Successful recognition' as metadata_status
                            ,
                            case
                                when dataelement_name like 'P1%_%'
                                     or dataelement_name like 'P2%_%'
                                     or dataelement_name like 'P3%_%'
                                     or dataelement_name like 'P4%_%'
                                     or dataelement_name like 'P5%_%'
                                     or dataelement_name like 'P6%_%'
                                     or dataelement_name like 'P7%_%'
                                     or dataelement_name like 'P8%_%'
                                     or dataelement_name like 'P9%_%' then
                                    to_number(substr(dataelement_name,
                                                     2,
                                                     instr(dataelement_name, '_', 1, 1) - 2) default null on conversion error)
                                else
                                    null
                            end as application_page_id,
                            dataelement_name
                        from
                            gom_master_metadata
                        where
                                master_id = l_master_id
                            and master_revision = l_revision
                            and dbms_lob.compare(dataelement_value, i.annotation_string) = 0/*
                              MINUS
                                SELECT SOURCE
                                     , master_id
                                     , revision
                                     , object_store_ref_key
                                     , filename
                                     , ATTACHMENT_ID
                                     , annotation_string
                                     , annotation_color_r
                                     , annotation_color_g
                                     , annotation_color_b
                                     , annotation_page
                                     , annotation_coordinates
                                     , metadata_id
                                     , application_page_id
                                     , dataelement_name
                                  FROM GOM_PDF_ANNOTATIONS
                                 WHERE source = P_SOURCE
                                   and master_id = l_master_id
                                   AND revision = l_revision
                                   and object_store_ref_key = l_object_store_ref_key
                                   and attachment_id = P_ATTACHMENT_ID
                                   AND annotation_string = i.annotation_string*/
                    ) loop
                        if not f_annotation_already_exists(
                            p_source                 => p_source,
                            p_master_id              => l_master_id,
                            p_revision               => l_revision,
                            p_object_store_ref_key   => l_object_store_ref_key,
                            p_attachment_id          => p_attachment_id,
                            p_annotation_string      => i.annotation_string,
                            p_annotation_color_r     => i.annotation_color_r,
                            p_annotation_color_g     => i.annotation_color_g,
                            p_annotation_color_b     => i.annotation_color_b,
                            p_annotation_page        => i.annotation_page,
                            p_annotation_coordinates => i.annotation_coordinates,
                            p_metadata_id            => j.metadata_id,
                            p_application_page_id    => j.application_page_id,
                            p_dataelement_name       => j.dataelement_name
                        ) then
                            begin
                                insert into gom_pdf_annotations (
                                    source,
                                    master_id,
                                    revision,
                                    object_store_ref_key,
                                    filename,
                                    attachment_id,
                                    annotation_string,
                                    annotation_color_r,
                                    annotation_color_g,
                                    annotation_color_b,
                                    annotation_page,
                                    annotation_coordinates,
                                    metadata_id,
                                    metadata_status,
                                    application_page_id,
                                    dataelement_name
                                ) values ( p_source,
                                           l_master_id,
                                           l_revision,
                                           l_object_store_ref_key,
                                           l_filename,
                                           p_attachment_id,
                                           i.annotation_string,
                                           i.annotation_color_r,
                                           i.annotation_color_g,
                                           i.annotation_color_b,
                                           i.annotation_page,
                                           i.annotation_coordinates,
                                           j.metadata_id,
                                           'Successful recognition' -- metadata_status
                                           ,
                                           j.application_page_id,
                                           j.dataelement_name );

                            exception
                                when others then
                                    v_errorstring := sqlerrm
                                                     || chr(13)
                                                     || chr(10)
                                                     || dbms_utility.format_error_backtrace();

                                    halo_db_logger.write_log('GOM_PDF_ANNOTATIONS_INSERT', 'HALO', p_source, 'GOM_PDF_ANNOTATIONS_INSERT, error on insert to GOM_PDF_ANNOTATIONS for l_metadata_value_exists_ind = 1 '
                                    , 4,
                                                             v_errorstring);
                            end;

                        end if;
                    end loop;
                else
                    if not f_annotation_already_exists(
                        p_source                 => p_source,
                        p_master_id              => l_master_id,
                        p_revision               => l_revision,
                        p_object_store_ref_key   => l_object_store_ref_key,
                        p_attachment_id          => p_attachment_id,
                        p_annotation_string      => i.annotation_string,
                        p_annotation_color_r     => i.annotation_color_r,
                        p_annotation_color_g     => i.annotation_color_g,
                        p_annotation_color_b     => i.annotation_color_b,
                        p_annotation_page        => i.annotation_page,
                        p_annotation_coordinates => i.annotation_coordinates,
                        p_metadata_id            => null,
                        p_application_page_id    => null,
                        p_dataelement_name       => null
                    ) then
                        begin
                            /*HALO_DB_LOGGER.WRITE_LOG ('GOM_PDF_ANNOTATIONS_INSERT', 'HALO', P_SOURCE
                                                    , 'GOM_PDF_ANNOTATIONS_INSERT, before insert to GOM_PDF_ANNOTATIONS for l_metadata_value_exists_ind != 1 SOURCE: '||P_SOURCE
                                                        ||', l_master_id: '||l_master_id||', l_revision: '||l_revision||', l_object_store_ref_key: '||l_object_store_ref_key||', l_filename: '||l_filename
                                                        ||', P_ATTACHMENT_ID: '||P_ATTACHMENT_ID||', annotation_string: '||i.annotation_string--||', annotation_color_r: '||i.annotation_color_r||', annotation_color_g: '||i.annotation_color_g||', annotation_color_b: '||i.annotation_color_b
                                                        --||', annotation_page: '||i.annotation_page||', annotation_coordinates: '||i.annotation_coordinates
                                                    , 4, V_ERRORSTRING);*/

                            insert into gom_pdf_annotations (
                                source,
                                master_id,
                                revision,
                                object_store_ref_key,
                                filename,
                                attachment_id,
                                annotation_string,
                                annotation_color_r,
                                annotation_color_g,
                                annotation_color_b,
                                annotation_page,
                                annotation_coordinates,
                                metadata_id,
                                metadata_status,
                                application_page_id,
                                dataelement_name
                            ) values ( p_source,
                                       l_master_id,
                                       l_revision,
                                       l_object_store_ref_key,
                                       l_filename,
                                       p_attachment_id,
                                       i.annotation_string,
                                       i.annotation_color_r,
                                       i.annotation_color_g,
                                       i.annotation_color_b,
                                       i.annotation_page,
                                       i.annotation_coordinates,
                                       null -- metadata_id
                                       ,
                                       case
                                           when l_metadata_exists_ind = 1 then
                                               'Value not recognized' -- as l_metadata_value_exists_ind is already not 1 in this ELSE branch
                                           else
                                               'Master ID not found'
                                       end  -- metadata_status
                                       ,
                                       null -- application_page
                                       ,
                                       null -- dataelement_name
                                        );

                        exception
                            when others then
                                v_errorstring := sqlerrm
                                                 || chr(13)
                                                 || chr(10)
                                                 || dbms_utility.format_error_backtrace();

                                halo_db_logger.write_log('GOM_PDF_ANNOTATIONS_INSERT', 'HALO', p_source, 'GOM_PDF_ANNOTATIONS_INSERT, error on insert to GOM_PDF_ANNOTATIONS for l_metadata_value_exists_ind != 1 '
                                , 4,
                                                         v_errorstring);
                        end;

                    end if;
                end if;

            end loop;

        end loop;

    end if;

exception
    when others then
        v_errorstring := sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('GOM_PDF_ANNOTATIONS_INSERT', 'HALO', p_source, 'GOM_PDF_ANNOTATIONS_INSERT', 4,
                                 v_errorstring);
end gom_pdf_annotations_insert;
/

