Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3802B606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0aY/6sB7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8WqsYwC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R+3IiPZntRaSHxca+pVEj9qamLcpc3baWpMr2o5wAyc=; b=0aY/6sB7wZzS5C08WbJ77RumiV
	+s8iRJwEPbEL3+51aQfWfqimxNAO07ZjiMGjKT2QQ39d5skc7VEHaYZDJFo8328cPH7UD7Cun+LUh
	Xbp6C+LTP7b9w8gtzrpij/1bdjRXYpMxvLk+zfIXyUeSsC2yZKeyaxHPgQ0U11gBr8MF6k40GBXwQ
	zDoyQ68RzWWgliIMky3KpEKDXqqtiCKmvl832JlHIo9emWPBzJpcz3M/GtF5eY/r1NJMrN1AlOTN5
	o7yO3P5IuFhOWhI3xj3548QvNSMgLh7e4EAe27Vef+KPXz1wOC2/OTUVwVgxXOv4Y7e9b5ItSVrYT
	VH4pJJcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0He-00000000lFm-43rw;
	Fri, 11 Dec 2026 13:03:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Hc-00000000lF2-21Kp
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:03:33 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCke2380337
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:03:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=; b=AFaAo0oTFDaOgn1e
	dLe+tC1pGyMH1jAkLvHY9yrs0xfoMf1plfZKDpcfz7Ne8jnkarFx7t7q8yEd7be7
	IeTa86NtaIPNHEkujkQrNNQdRABOKN7/IroCezT9DHzxTEgHBv1DRJUSMy+0o9Tk
	KLPQqBTUS0xteCdycos9Yswq7GmubK30+bsVNUL0Dz+PxKBiSu7jimqlV8hMfZHY
	vdy2RYKlVwCh87oRr+Z3KG4+dMmEoUALZzyEqpGUhaUjRub5qEDCTy+JozGRollg
	T20kjODih7xiRqF9ERq7uBcVkcUbRuqCtxCvZm/WwQUedkUlCaudfK50gcsKeK5X
	xDq8QA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbaf8r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:03:31 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso20258137.2
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994211; x=1797599011; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=g8WqsYwC2YaPrZJQmQJfH5ThrVafShuV17JenioRidU3j0QoDu5JEqRGCium7nDb7P
         F0Ohscs6bhc5J9g336qWx3wJq87Ac9DEbziqHDQf1JoG6h6lpEHPJ5/vw9iqUtwK03SK
         ktv/SK+6kCIf0WQ+eyaZUy2gVzzC6UgZeAZqIXAygEVfDjBp5bxT9nNksm2663GLH6lS
         9muAL8AUvYKVgAY0WVkD/S0g1g20SlvaLYvweoR+Xkh4+glo5a5TGy1XaH4hckLAT9mn
         raJBo8ZgO4J7u6sHMYJvHQHto+dIxBcBtc3taJoRadQOFqbKIVgoKP6hJzVn3PCksYcm
         8Q6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994211; x=1797599011;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=1mdtQRkrIY6pPXHQ6KNHurN+gXo02mlTGrzSQjKhXrW0ruiXtarN2ALDlNoXnLnyr0
         9c0xWWCfsXufzGA8RIZ13PTOiC3+4EtKBeHLlmMA2avS2MqVR69LnZIyyLy8K+AsG7qs
         W3BzsYy+JkuhrFRAzdBMLcO/3gptzrQs5max1jv3BGSRUljOKo/kWNtZstVchpv58U7I
         kd+1QhIHP9auxeFnIsJpS9TPWmisIMXqXa1G5MqxM5RdEWhr7q050M/AvMr0+cEJ/DF/
         qsXDGdxpURF2cPSr3ZAH/jSHJhrkIlSKwsWMKqQ62eW5IfReHwXw9lXNN26XX64Z50Pm
         KlFw==
X-Forwarded-Encrypted: i=1; AL+hErHpCXtJgwl9029cnwD/S8bKUVBuncKgsnlyMw18Qw1cpy7QQ+UwqEhov+CyDh/8Nt4UT+UTdmEpIDs=@lists.infradead.org
X-Gm-Message-State: AB4q+uF+Tgi0ZEGVtX+QhfVWuQlvsqEPOKaPewQdePxw+QAq5oYsLuYJ
	8385tF58tjN8KoaZUHGUTpMKD85rNHoCrTH3+iWJNBjz3FCGzqf5bDSSB0apPvDzQZNcdzwr1LK
	KIMAjZ/wVdpoqRN1Gqw/DomfU9fbM5FmiAsdjdtxcfwNJiB44DgUdJXHHnRIfMf8oTdpb
X-Gm-Gg: AZFdTZeNosxOo27uMAL3ktCnNwSf+ppW8Ys2onT0PEGjo1lMJOif8gxVZ/LeGvHqUCC
	JrF12WXSJ3oFlDBP2YfeoZRzQoMtJRE5DCDxt/xcwuJD0GWuFazFSofU7n2H2uhwLakSnE4yeKu
	LXPufI2jBs6bTKYKYBdUAhl1rUV4nBLJ9OjRJQRo3SKVoc0zjHIQk7HY0IE993+C1PSvHWq9EmK
	8FvBcbj8OhPCZGRqnoucViQGzhq8Vn/XSRPI+3Z90WWh1FGcacGpaBL4FZxzxhbPN06/HxF/u3g
	1298Nscu6YrbpfT7vkUX92zkCdaFOg9DJF9O7FN8Ichs3/2nmYFbEz2DYxpgTr5qR6CJaQz9mD/
	ZintGod3xD9g1u6q5T8vBWPZM4GUhImd4q9GZcUgyPBsmYOQxacRNVgtTXJfh8O7Fjsnbc4Q=
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229714137.3.1796994210717;
        Fri, 11 Dec 2026 05:03:30 -0800 (PST)
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229600137.3.1796994209890;
        Fri, 11 Dec 2026 05:03:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm677849a12.24.2026.12.11.05.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:03:28 -0800 (PST)
Message-ID: <30ade22d-d642-4235-921e-5a83c221f765@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:03:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
 bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXxzU+7uoYfh9E
 ctwHP+dx4j39lch4XeiHHvTjQyWtw4dQ0oGlxuqfYu42xYSzd3GTcVC58HHKAapcGapPQwuFR8U
 e4NBPLOZe8EjbACNaT9HVxCjU6WwfXw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX06KJPt1YbFrc
 wlqaVg3zy/nEzDMsgLdyqx+vqPODCeOoNkYVYPfp1GGzx1bD0kA6On9F6ITrl5qPAUHLPK7MMG1
 TAZtzV8iqZ8Q0tBnVeJ1k4/eQ49fYr3gF/8qnxXbkBrvM2cLFhG1AKdiIl9azbX3aX5KCIJo3C+
 gZg2pwIG4xgMJBEwqQDNHTmbSbVd8l/HRXF36lOH7+otzS3RdA+YY676Nc4hyp9yp8KuL9FA8Q5
 058wf/aLatERvUfJ+X/4aaYgKsy5hVW2tKglv0+6b1j19PMaanXIHLi1oihq86/jfbbzEnEU5rp
 vXhtwEJVrwQNPWnPfeX7wDwC+qdsnmRm1MRQPXFutVCq0f7au6fVXWDszbv6XnUUI69kSXUB7Q0
 aeojt5+2cIHjAbr14SmH+BLmXxsUhZ7ZIDSHjvqZlExzIs4tmL9aa17DszMto5ACedDlaov4vJ2
 43JutZkXENb05hAUS1w==
X-Proofpoint-ORIG-GUID: tGPvGUHBei0krSQMAfxCKw1AvC_5vN7s
X-Proofpoint-GUID: tGPvGUHBei0krSQMAfxCKw1AvC_5vN7s
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bf4a3 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=9W9U_xOxHLDOchfZAFIA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_050332_528047_A937EF51 
X-CRM114-Status: GOOD (  18.36  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Prashanth K <prashanth.k@oss.qualcomm.com>
> 
> Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
> so that PHY can resume without losing PHY state.  Allow it to turn off
> when init_count is zero, or when set_hwmode_dev() isn't supported.
> This allows PHY to consume lesser power when nothing is connected.
> 
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> @@ -16,6 +16,7 @@
>  #include <linux/of_graph.h>
>  #include <linux/phy/phy.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/reset.h>
>  #include <linux/slab.h>
> @@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
>  	unsigned int pcs_usb_offset;
>  
>  	bool invert_cc_polarity;
> +
> +	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
> +	bool toggle_gdsc;
>  };
>  
>  struct qmp_combo {
> @@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
>  	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>  	.vreg_list		= qmp_phy_vreg_refgen,
>  	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
> +	.toggle_gdsc		= true,
>  };

I believe this probably covers all PHYs supported by this driver?

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
