create index halodb.idx_mpd_pi_term_type_fk on
    halodb.mpd_pi (
        term_type_id
    );


-- sqlcl_snapshot {"hash":"5b4248cb649e97aea57f397853a33691cb818e6c","type":"INDEX","name":"IDX_MPD_PI_TERM_TYPE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_TERM_TYPE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}