create index halodb.idx_mpd_sp_name_variation_type_fk on
    halodb.mpd_sp (
        name_variation_type_id
    );


-- sqlcl_snapshot {"hash":"a84feb00e27ee17b40d1dcc45c77282841b3816e","type":"INDEX","name":"IDX_MPD_SP_NAME_VARIATION_TYPE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_NAME_VARIATION_TYPE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NAME_VARIATION_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}