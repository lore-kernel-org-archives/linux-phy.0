Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E53606A338
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 10:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fq+O06cY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZaad9SX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LoSpdY02
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YmKKz6Fb7WG7nqMrsQpcvt5JSPh9pqm7ReEsrgmPxDQ=; b=Fq+O06cY1RgA4URdCgMFeq19ZR
	bRQo9UvSwRB383EX8OueCJMdc4QHme3xRVC4xiyAiKXyH+8mgoDysmnBGRsPLyPlhF2HEHR86XkjL
	KLcvrc9RKIU1DjB7Swol35Rljn1X3sTo2et6FO3g7fvI1DagGixBe+8x58LO8uQK1Dbxi9z7MaucI
	lOj91TO+iorpde7+/MYe/dvo38Uz0C1KyDezt2rd1WttC1Nh3LSyDrIoWJxha0A2nxSU8Z0Q1rTLi
	cq8USiTvsucSeauw/W/jAPCH+Tat/VI82MeXA1MnX3Yc4NxJyqxK3qc/Uljvmu4iuhu2iqlR5VERt
	C08uN/Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQz8-000000003Vo-2xEW;
	Fri, 04 Dec 2026 10:57:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQyx-000000003Uw-2uji
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 10:57:42 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GRxR233099
	for <linux-phy@lists.infradead.org>; Fri, 4 Dec 2026 10:57:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t5sMqsFkD4DeE7z1lJUHdOpv
	adY+yi7Fb7tDPtJa7M0=; b=RZaad9SX/Ao5ZjI6oTqrmXW+hB0RhdiumPQ2KMOD
	zrMInv2VFM+olyIj5emhTcyo2KBnF9LEHg5y9r+wAny4gbyRG9fqjzm9fswrRtto
	UMcvkUUgwZsbNzcEMbVS5bkNjNRryn+iO9dxFtweq/4QecCd3fQ8TTvougGioT2S
	rvVhnFrD4n0J8Yh0+MAdndUbWiDVydzMY0et37Z1HLX0WzEOXe8Az+Fi+qMD+0f4
	cqHgt5ab5UITHIuzHzpKSLFx60Srs9HKqwJpYiBmGMP0m2uM3Aq4fUrtM/ONZcb6
	nmsXkpVqmbjYsTCWmoh6+IciPu1w5F7qweaRpecaS+eijQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0yny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 04 Dec 2026 10:57:38 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d27e34c97dso184140137.0
        for <linux-phy@lists.infradead.org>; Fri, 04 Dec 2026 02:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381858; x=1796986658; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t5sMqsFkD4DeE7z1lJUHdOpvadY+yi7Fb7tDPtJa7M0=;
        b=LoSpdY026R9ML9y1b9YuGvghiMnyoul8b1PNRodDuuphP9PtH4GW2eMg//YZHvh036
         7xOIOT08GM2AqNaNBbWmt4yl85YzfHCDGg8EtHZ8vHoPXRme8aHUrScH5WHL46QJKlPj
         mY+8qGUEKKXpr6kvfTWnwiuUTlJjxKAUxhzkM1bixNZbnapi1UBCN3WpVKvdnoiHtT4h
         KwWunNwfTh41Bur6VVvRFbOOp1jlTfcZkSPMw3fbX1B3n1gRpPGzO/IMsziVVpqkefDW
         DoXSyjrN84K+3bYZFBf6XnrqcYBesT+78SH35OtpIXXiVI1AZD1vZbF2TjVmHGU35xjM
         SiPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381858; x=1796986658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5sMqsFkD4DeE7z1lJUHdOpvadY+yi7Fb7tDPtJa7M0=;
        b=XfBGfravttsfTdLJleJ1U8hjKJ89qP4v5EQT0HpRWvUlz1JFKV54lVizj1Aiz4Ej9o
         soN8u+qy45puIStbhjYe/9iiEYuqF3kmuPZ+DfuwywUQ0wEQHmtkmJ3/KO7doOAqfBcR
         LkAC4FnJNHW2apypQgeoNMBLWScUEAKGJZiYUN1pzGebWnp+vev+nGpJk3STXNgKJErO
         Yfhxfcj0XzO/DUwlOZ53crALV9vuJsfwHF7JLWa+0Mr/sUNel3eqlnA94YeXmTppLemk
         iYKk/Rf1ssfczWKynv5mDxMGu6NVYKVHHvVYRxuumiv6Btc3yecm54v+7/i2Ehn/agKU
         vYIw==
X-Forwarded-Encrypted: i=1; AL+hErEb38jxATzpGNBsaSki9271nnEL2S+jGIATQOnOX1bhaFr1txHKSTIMRz/s6zk4PnNoxNrdgrXcXjM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8ahNtVci2nfuYHx5VFsEWdJ+kLZbY0XM+oGSYa1ut0MANtyYUE
	QlQADvYAAHS566F2Y8pD3Rk1gxZGvMo2pQeX7eMK1BVoFapr/Lb6tah987JHO+I4HBWMbA/c59/
	XaXSw5UCkgLBC/12IVyxOL6y2UDub/PTB2ISgA0TgFOGUyWb4Gk86D7ci+ZUY1V28ogHR
X-Gm-Gg: AZFdTZfjqmEPxw4QlOwuIfBn3PEZpq20U4HUCJrwy94e/7QT6WZnhYeNC1MOplF2r5v
	o5Bevwwv8hT4usKU9f4ejh/OblspA9rXf9FhLMmnNONMlJ3vf2+HDqqmDLe7jESDMIk7dTTv6eR
	nr+8ZALTmfFtLrJhN3SJC4bczjRCt/6ENXreL6U4WxpP60c6fewZIj9sBUmKoStjk074BhtCrRK
	FUu4i9oHPlh//EroroYN0cT+nXWWeJlaFhGZPLu9HO0NfJkS62L/WTZbUA9tMoAbR8AsxlH/pYk
	dW57CqipXRIjTVxITuyE9pgsyXV4IXhAGI+F2wPT0BsQge5TTydoxxJAxOafnEv1kJTuYtI5de8
	XGj9x/kewdUDSpYiKmyqsUM3laj+3S8Ee8nb2KgSon4BbvDsvcQx0cyaDdp2/DQ==
X-Received: by 2002:a05:6102:3f90:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7daec85e85amr1057698137.28.1796381857703;
        Fri, 04 Dec 2026 02:57:37 -0800 (PST)
X-Received: by 2002:a05:6102:3f90:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7daec85e85amr1057682137.28.1796381857111;
        Fri, 04 Dec 2026 02:57:37 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm4834224f8f.10.2026.12.04.02.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:57:36 -0800 (PST)
Date: Fri, 4 Dec 2026 11:57:35 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/5] phy: qcom: sgmii-eth: rename QMP v5
 initialization functions
Message-ID: <axKcn6huVSkIETqF@lore-desk>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-2-95bb41a719c7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261202-nord_ethernet_serdes-v2-2-95bb41a719c7@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX+qbTmX6pLd16
 ZSONCFxMeJ+d+bZJNtVR/2Hp5sHSkqnKA0HvGE/IDdA/OxxfI0XyqJuuNKhOITAwOzs/8njlVz7
 shWo5rKkSDB40PF1QARofrNBkF2soMw=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b129ca2 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=i2sGpvDsvtT9cK2c7ycA:9 a=CjuIK1q_8ugA:10 a=51CHAEuU-iDNKoeh2vkA:9
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: bn5UOoPAX9h1b7KULPm1x73lFQlpz_-5
X-Proofpoint-GUID: bn5UOoPAX9h1b7KULPm1x73lFQlpz_-5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX3UAxhT34NL6k
 zcbR4+u8FcgXx1in1ieECx2Ri01LES35ogkGM/XgNW/nIXBaAIJwc1FJSVV7jumVjXzNPjn7rvy
 qkOVpjZH972FSiQ/DGtgVcnk+cpniZ8uYmPQBOS0O2OSu7VwmDp1w3it/JtATLFKCIFRFmDaA5f
 SA5bxQOYOmH0uB780Hi8zgpGQdkPlB9aCLD+/2gdwOXyY+CTAjETv3++LbITupHv845zM7HfQjX
 6rInDnqB8p3Z8lpVggc2Pyc9a+6ah4bJbulOEVZ5sWF7Orqu6TJTKXt57qfHvkE9s6FVQRL1EcS
 x3uej0XKGOKGqTmv6m7KrUlAJoGUobonEPHMb0JqvzVp7YxPxWxX8MuQQ2yrVI60DyRlAbeyXa1
 y9tYgKKDXbtzTDJarP7OQbfjKi3xdkxQar3D3sAZHewxWU9KE9Q+CoJrJ6XZ75Qj6W0A2pZhSPP
 dgdnjJ1cw7unnpRGqBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1011 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_025740_953904_56A1C668 
X-CRM114-Status: GOOD (  18.81  )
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
Content-Type: multipart/mixed; boundary="===============0443376665470756778=="
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0443376665470756778==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="1rtl0v8jEUL2U2jk"
Content-Disposition: inline

--1rtl0v8jEUL2U2jk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The existing 1G and 2.5G initialization sequences program QMP v5 register=
s.
> Add the v5 generation to their names before introducing the QMP v7
> sequence. Update their call sites without changing register programming
> or mode selection.
>=20
> No functional change intended. This is purely a cosmetic change to
> prepare for the addition of v7 initialization functions.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qual=
comm/phy-qcom-sgmii-eth.c
> index 04fc3e80b496..196e9f057387 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> @@ -41,7 +41,7 @@ struct qcom_dwmac_sgmii_phy_data {
>  	phy_interface_t interface;
>  };
> =20
> -static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
> +static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
>  {
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
> @@ -129,7 +129,7 @@ static void qcom_dwmac_sgmii_phy_init_1g(struct regma=
p *regmap)
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
>  }
> =20
> -static void qcom_dwmac_sgmii_phy_init_2p5g(struct regmap *regmap)
> +static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
>  {
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
> @@ -236,11 +236,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct ph=
y *phy)
>  	case PHY_INTERFACE_MODE_SGMII:
>  	case PHY_INTERFACE_MODE_1000BASEX:
>  		/* 1.25Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_1g(data->regmap);
> +		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
>  		break;
>  	case PHY_INTERFACE_MODE_2500BASEX:
>  		/* 3.125Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_2p5g(data->regmap);
> +		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
>  		break;
>  	default:
>  		return -EINVAL;
>=20
> --=20
> 2.34.1
>=20

--1rtl0v8jEUL2U2jk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKcnwAKCRA6cBh0uS2t
rCraAP9tIZhfclt/68nA9ywMG/cDP30Qj86d0xy8kqM496kGvAEAi7vdxV6humIa
bJxBinOwqdf2E+x5tY21ICO4M6ryGAM=
=BMgN
-----END PGP SIGNATURE-----

--1rtl0v8jEUL2U2jk--


--===============0443376665470756778==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

--===============0443376665470756778==--

