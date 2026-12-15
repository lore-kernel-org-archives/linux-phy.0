Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4E6606A32C
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 12:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LYdgAper;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSs1/3Uv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VTF8LG06eedc1CvvZQZGf7nxM6O5HTMyrozo/agqMxA=; b=LYdgAperv+dPV3WZ8cWbt5mTTi
	7B524DR2z6HibFE/+elFTOvxSRMMjGX68nR6Uk3UgzXyJ10tHNtDZ8W1B+57imhFeMHtcbzer9xiI
	Q6U68/ZzsStlHbbGi6QRi7cZ5N4FHQ88X7zq5KwsUFWvhdwBBmG2j4e21wdPYAUvz+3/UuRy6eQuh
	E68wRNWnCSycpr5Vzte1cSbdGyCD18zs9XTuG7cwHzUlT3icCWcN5pzFpMjDEMOgHc/BR8cPDRczN
	UhlompbkuqCKyoQINTGYnZDpny9HUPGxQ1GddV5A3CR1h076NLWwHLJrUA1iHyBSKapN47RHIRl0R
	pEFJR1rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRhk-0000000AUm9-0g1d;
	Tue, 15 Dec 2026 12:32:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRhh-0000000AUlF-2z8M
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 12:32:26 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9CnfL3215674
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gucbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03bf163d9so171543e0c.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=WSs1/3Uv+z0roCIVDv9ewFcP2NZWw2pH+9xaWwqRIFPPpnc8C6yVPZ6KrgAqOt/o+I
         GgBhlJqgZ5c64dOM4a15NYmnt580V4qsKze/MqGhyn1UjsQos8vzf/KMoK+Dx2I7DrU5
         Bm738X6EMFK9UqitCMdx2Mf3CX4ibSIBkZwqQyTbmVdJ4CnA09DQTzQSsaN2prZyVEdk
         uM1iG6e9I9ww4ZKmF7uM8KpTqntquxSTxdSZt/stEwzeLh5PHkKeE2d6fPuQttxXFBU/
         DTYgcBRT+QPka4zxw3H0BtXMY1B9xfZICiyHiM0ef4XZnPW8yRFGQXAde0VbEt5jOonJ
         2oKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=QlKtAxk9Xz4xxArp2Nlkf0qMiIrTXXvLhEirmo9Dgdrp4+7Qo1coZdNnKWtngc5ClB
         0g3KF/dkJBWSz9+sSBZ2i/nTyFjoiiJbeKI57HCV0BbMmPthvOiHgmPEMUjKNdxH+jNN
         3+pTV0GLsJEf/TsVqC94TLmoQL/Ra/qy2V1F9+eoOfz9mX1ugc/HAajtlZJaf4MEPQBF
         hKX/PCwKb/WDh6MaUv+W0ndOxeHKcUPrmOIAtYzSf+I7f7UaBL8GE3vn9kXiGOjNz+GL
         FQZbkpSVBINWQJqDXuPJv2TjtTIfOaqTh8B05MjefwLwaBl9P50yjfIB2GzGGTx+06u1
         twJg==
X-Forwarded-Encrypted: i=1; AL+hErE18zClnO6sBAlOApBXSeAMrZ7iCTy3ylaXj9nONPPdgL26xKequ22PG2MpONuZ6XceBDfRpiIUBNE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFIEglzswsmrYC7TxqVTos0NacEe1PJRfdu9MtLvFD/54Vq6jfr
	34jZXgTRJ7tAFsfg2HKugPYYlVdy3Cy4FdGBRFGL8ez3yNEtZXDEnuyHuGUDr6GJ+EQ5Po0kwCK
	ZtwVPb+qTqJ4I4TpPcSdk4kDFkUEaDHawOWDnJG3xf6dzVNutPq8P3qxAXORjJ9pyirVi
X-Gm-Gg: AZFdTZeQqXhAdIE9+l1pe0APXiYTqKGYxswRwnkGMqqR7Trvz2krP70r8slPuzNnRCd
	pvwgpvzzSqkm8lt5I/lnN62EUE/oE6lKu3j+7QyikOylPgVByaB4C7UbCRqvsntppimcE5ehxrM
	LP2JPsag50etwacyko1Pe1vNHjKzUmIVUtWLa1nYUnuqxbPf3uMQVbTpO9nOGmgYjs3DeIUUS32
	Wtu/jv7SL4GQoOe0bkBn9QZAZjgLEAs7ISFkvNvOS5ZYIiYM2IXy5WriJV9jYX5DN6NBUlArhlD
	Ips9z5Q3AbD3jRYlEvaiNxf/L0tMgp1pajoRiQnl2a8W7o1gFVji8gOeBcxNdsPbJZOTFiNhta2
	q3SiaH9SOK/sAD6B/S2yw8QWciTYRxhXpWK5lUWSjBeMGX3hBa8Uev6JdXmtnXO7s1WLhlW9/hg
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152263e0c.1.1797337944099;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXwfgpsFcmD5+P
 7N2bEmyRkXqWEORttwbq2edXpx4nrvrDZgwrnEQWPwfCTxZL55pp5n4Ow+HSHNQ9RURgNHmvJWh
 o+C9RZ61n1l6puBqY079eLPaLSfl9MY=
X-Proofpoint-ORIG-GUID: r5bsRjbb0HfDaN5fIONsR0wGUzW07RoY
X-Proofpoint-GUID: r5bsRjbb0HfDaN5fIONsR0wGUzW07RoY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX6Rr6wktTPYnQ
 Q8rBoVlJKnAwv45I8eZcwZzPveUzXlDB7PAuugQ7ggO5RgVJllqpiDdoOkhU+h8Erd95W4OsE+h
 qp/TysgIEEPVPeCkfTMq89V1kFF+4BG3L1Kiu3aXIumK9EY+sVuH7WsywGZvqAZGdMIoK4wC1CE
 MlAIbNw74EDKx70iLjU9ptUIB88ewKPU/AtNTJe6qJ2VJ6pHRn9xgHHBaatYWaxwyZlhrsGNXZp
 GfpvwtJcmuzG/eZrrHcpFvuQg2+nTA8Lavd+AvU9nExLHTqTOQELW2z2YmT0i6m/QeHbepNqtul
 FduEosunaEF1gKrXif3EvpUtoBCJOEx5NyGak9fbsqMhfw2ujtUXsOvoyE/6HAhSnicFTjihZxr
 6wOx609zCLjbJKIeaGa8gDfV1yIf74tNA3Kk/zeAeR9Hd5FX7IiCWsT25lywZkamcOD2K6WUwmf
 q/vGuy6e0pDEcxP/Sig==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043225_752934_A3D6FDD7 
X-CRM114-Status: GOOD (  12.74  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
