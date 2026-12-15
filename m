Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E33606A326
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 11:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sFE49yXq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZ5S/hrX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ga9tCrCp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aPDt6rynSW8JJYo58+j2fzN3iOPIriPdMrpQGdWyvYQ=; b=sFE49yXqm7NPCIGIycNqFma8Da
	Njez5jrsG8WX4RGAvl9X+aGkhyxC7Hwxzpf1u22veLVws7SAaTr+rbP3b9/pCf9CXIdNfqZn0LQ4L
	6QXh6cHp16vlMyTSlKtzkinqIXn08yc3oSiGkLks7mqRGByyJy9r8djHijQApHXaaxGKRjBfrLTd+
	d664hsp0wEiVV9owBIn4FKuJgYmp/TBjF44hZOXrKqbBhnbqdoE3B4cTluGwYGC+iIy9dISnEs7gn
	FB+GY7y93J4bXL9dNr64XGD2PbhCFJncZh5QywKAcxM4OinEbrsoH/0PjjE1CKW3Jl5ZlXx/hUr5Q
	zQE8p+hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQf2-0000000AKEi-2bhn;
	Tue, 15 Dec 2026 11:25:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQf0-0000000AKEM-0KG1
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 11:25:35 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9GvlV726525
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 11:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=; b=jZ5S/hrX0PkMyFG2
	uafve+beXI0dxxYXHWPPH4e3i9ErVljBBQfRR6baCNvxNiN/Wnb4rn+HTfUFcyQT
	eztQ2wqDJmXDGpsS4Ft21kNkwsxGtXMheMvcYhANT20uTX6Zta6EhIds/F9jwtTt
	5FGLy/UUs8F7aL1wgKqDHLXAObSPS/5/MbdHM5nbbnQyrb0KfSwvK1LzMbd+iXlq
	sjj+P4MGWopl1dqFdwZr/H1GUHXbCH9Y6n4Dtvbw60fcFmeLv7Q2D96rm6/57p2n
	X38FIUsZVrLIKez70IcsTA4uo1e3okPa+pgx0Xokqjmzo3PU0h5npd3bz2hfgzkC
	0q4r4Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtfg3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 11:25:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94ca150e6f0so2321285a.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 03:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333932; x=1797938732; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=;
        b=ga9tCrCp/4pAdoOMvk1eLhxgdso1ee00xn90+Ixi4RgEpJCCOomg8f29iRwykBfZb3
         T0WTbp6AV25aG3aDx+vLYF0Sk4HfIsl24msH3UJgeqZukHTEm9ypWUFe4Wz3XdA22KbK
         UrahKflu2M1LXcWwRhVDallGznYnEMKuVsdlQ2PotcoA9npkRFHQ2nXefjVwDrVlDiaF
         RpXh9jaPuLugpCT4ylZzA/cTEXlHh+8niSHzwjWasZkyH6PVyjv5bIjqokYuL9i4ru4X
         fo+brI5DKDZvoSbvK+G5loZiw7H5eAruLGQdj7roPqS1IsXwh7nA2zgYnvjMs/nmkn88
         T5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333932; x=1797938732;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=;
        b=2jehTrUQIKgqh1Ox5U5MGF9AGh7lz4Ypw0oF3bTtzEctI96gm25RPKiYipo0USPScj
         FWzShuEscSrLCqFC/p8AkYpzWQjdmZuvUqo90634TawwGKdxneclw2csm6+hTfYjuuqG
         +cU7NLB+fXrK9JmtokXdhRTaCE1wve/uVXPX/BaqNCSPB63UD8VOolOUjvmfLF3t3zHn
         FVWPv+vZ+tOyC+85+wUt/7wNz6ymEfNsVyb1wyAz/gVt9V/wndR6I7SpNthqhzF1VeoR
         Tuh6VEbZi7sLaN6zgJPanHT2M+cZrJ0imZEkx40ZiCQwZ7w6NRzgHyNZoIIuJBPTjbgK
         X7Qw==
X-Forwarded-Encrypted: i=1; AL+hErHP2Z8+kSL6dgoE2p32ckE5fE9m680kTTJBNa1HRY44LVHoTkroza4gXk2h1IcqSOeqy//WjRWs8tE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFRFIY9966nHH2w5QjIzKsNklXQZf5FWKrBo5CR54T5s+Gc6omD
	gGwQTv49xcL9YsiYrYJ103w6s/gRh3HFYTMCInFSfAZyFZfHP838shapDDviwnWaSxaHV7aX0HZ
	JViP/ABYvYKdP+WtCZ7RRiNbui1B+RUCshYny5Rt0T0/PcOcmKAUbAt3ix1RlrB/HN0qJDv6+u5
	+O
X-Gm-Gg: AZFdTZc2lSS+ECFXTtoRX5rdXkUSBJm9BEfXu6it5Gi8Z/yejbH68At5M7pdCcrQCfm
	zNPNg+KgQL+vIrVP7NGnqgnrg4lQWXUI6O2k7tTuOubhDpQ/JLOJpfc5tBI0D/AyPGLqSWT5+eF
	ZQYp/XuTenFkybxzb6XN7/GwI3CR4KZ6MdgOJVVlx1KyB/5GtXYfthBDBgByt4OVb36XPtR4vkh
	NhNIgbrH3oly2zZjh7w25yTGYugEYxeX+J4Wjzj7pPoERozWdwhML3YfN7myY79gUhbpF11SENJ
	py5C4lPMSbP72jOOPV4vT6NH/2/C0dyT0c5bUSZpa7t4ys7tACFR0Zj7V9B95AHVvIvm7U6MU4n
	gwIt8e1HfGLnJJ9HXqDnDFzW8rMESjoDWxvlDhcSeUD3OXgpoSh4+3Hrih1Pb59R1HkMijbQ=
X-Received: by 2002:ad4:5c85:0:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-924238c2017mr39787316d6.2.1797333931955;
        Tue, 15 Dec 2026 03:25:31 -0800 (PST)
X-Received: by 2002:ad4:5c85:0:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-924238c2017mr39786776d6.2.1797333931377;
        Tue, 15 Dec 2026 03:25:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783edc5sm46878766b.31.2026.12.15.03.25.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:25:30 -0800 (PST)
Message-ID: <0df2e461-aefb-4847-b96d-532d2a9160a2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:25:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS
 power state
To: Tapas Rana <tapas.rana@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Wesley Cheng
 <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX0ZG/V+EEUHQ6
 gMeFNI9usBNCGh0KSa5T/saZhMtWU8GbcFPDdxfcf/z7oaBd0VtnftToZg16nbj7qnrR2JDyrpT
 l7vv2QZXePgZuTy/eRw9wYrZKJscoacfow8Bbr6cJk+xujTrwyyhV3RHn/T/zgfwHiXuAvtBvUg
 VNQVuvpZlCWMnSDrHUznyMJlnNcrzmz4fa3W5iBdunKEKJBp/nwlCxjNMHmgQnKmIgrx8qDN8h0
 gyLJHsiUvKq7d7A6TyjAm9sYmn1fMwGziqiFT888IC+qj15FqOYUkX5jeDjGBWrdPdseoeye9im
 azBxCTamBd49cue4JhDGwC6IqTABGLOpuewzcfvsrANjNfTjmiMCP3pfieHwRXATrpXxDDorINs
 iwDdC9+rQD6e4MQj8ZHrzyTEJ7cki/kagGao/gST7xIcm9PSAPJIvTT0jl8Le95jDlhx9CANxxi
 MohaIeyAw9BnOEjiiLw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2123ac cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=lrr68znjWR4eJLSb_qsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: LcCx76ZQRBdccgokAD8V9tKU7BTNATfY
X-Proofpoint-GUID: LcCx76ZQRBdccgokAD8V9tKU7BTNATfY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX92qh0rFKUYl0
 dvOsi2p9CUsKX7//1O1CPT6GLhRAielKxmhl+hjBx41DI2ubLTfnlN1EEreR0+k7Xmqwv6OaFJg
 0RwroyKGhbvl9lRY7G68OTbd0+gcoc0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_032534_265259_97DD26F1 
X-CRM114-Status: GOOD (  11.16  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 7:08 AM, Tapas Rana wrote:
> Two registers in the glymur USB3/DP combo PHY init tables are left at
> their power-on-reset (POR) values, which differ from the characterized
> targets. Program both so the PHY runs at its validated operating point.
> 
> QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
> trim. POR is 0x20; the characterized trim is 0x0a. At POR the
> charge-pump/VCO bias runs well above target, shifting Kvco and
> charge-pump balance off the characterized point and degrading PLL lock
> margin and jitter across PVT corners.
> 
> QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
> sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
> shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
> instead of the always-on analog supplies. Without them the PHY forgoes
> the lane-LDO power optimization and loses the margin downstream blocks
> expect in those sub-states.
> 
> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
> Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
