Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E766606A33E
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 13:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bddDhaiK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwXJKHxk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vn8BANTv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1st/gGiQEMf78aDC2CRh0VtTpd2mcx5UbeKdryW1eCg=; b=bddDhaiKAXjyZex42XTMn8bnUD
	v6k2fgEM5cCPtMXZBVR8TAM6ynTxsKdBWyaFUxmdt1LlzXi4EyspPIFJA5ZwotRgXb79H71sDf3cB
	b0A2DCT4PoxMiQcIjR02oQ4zJ8lXOU6D2GD+wqtU2hZf5zr/4CzOvURWgoYUGP/VQ6rDOSGzZ/AZL
	1y8AIzGKpSs2JB7UfvM57ARr3PLMxNGFZKThyfNCYkcpUsY9DyF9Yb1vFywpPzU6htyC77iQ/E2K2
	JL8HuD0XHY2U7NILsroLx/N7xqtuT6SP0eybFsu3+uY+p5jHb2ofsF6xqd6wxuqoLw8ShRLWwNbr3
	1plSXbiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbefH-0000000FLsl-02WX;
	Thu, 10 Dec 2026 13:58:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbefD-0000000FLsB-3E0E
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 13:58:28 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8K1ke513212
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:58:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EMWpDpEg1wvcPLfrAUyg2TGj
	X1WWlzBbunYj8ruciaw=; b=PwXJKHxkvN+4Uzce13WOsXnhzX18zkmrcYxffq1F
	Ha3fvNRy5Buj7M2Cy98nyvucVNxAGMKthM03UrpjCa1rJBngo7nR/RMLbxOYRGVK
	24gXurrcR+J+x4aLJ4ww8zTE4LPtCfRtL8RJzoJhlRhtpPgf2stkRIgkX+shmJXH
	ynlXS6gYYCcwrDPURen5Ikl2++zOWQ0Cdwab96pKWVPM4GWwWQdNYLnwOIoy+Wi+
	LoVZ8UMbWszRlNB3nPNafUiViPL/KdnlUnKCIc/0sSPbikrIGmybb+4NLyFI4UIe
	1H7eQsNqegrY/ZKiEIVdFYtkkOsMw0d+N8jPMrCbWV4cbg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k41gx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:58:26 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so329429241.2
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 05:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911106; x=1797515906; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EMWpDpEg1wvcPLfrAUyg2TGjX1WWlzBbunYj8ruciaw=;
        b=Vn8BANTvJY1/7ObrV2ZPP9yuSCwz4zCT3F/jkCMDLr9kp0+F1LWdkabILhfSG0NP98
         9+cAt1ox5yUc06DjiTfZ1dRdlLf9FUVxWmpWyy4DTOEgXy3RaJumZsZSNDP2Ix/g5bMq
         glYXCnoUdeSYff4v1XoWJNkJXLwLs1hFi5psE12MED+2oGg1z52pzIUqmCfQWlXm7uHX
         Pfu56g6Jhf8qbC99UPQWwx47HHlGN4BXIC2WpN52wxM/ThxPEPT8y45VcstPJrDxR4ko
         m53p4NRqwxg9FOr7w4rBAbpaLk3j9nsQRG/fCrNn6bDbUA3JbeVvWTNyJwRAtpj43U+i
         82Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911106; x=1797515906;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMWpDpEg1wvcPLfrAUyg2TGjX1WWlzBbunYj8ruciaw=;
        b=Z9UnFA8Oe3lT9q83EbW1TTrOcMOwmRCp9HIU+r7aoVGUe+Or1VkTtfgvNRrJIPlAoq
         OWTKgSg2yAP7uyTJSFKOkNdQcpx51CzxPEdi+Gm4glPhqZfHmIW3Qk0CkeXAFqjD+Ev/
         iZMdaqM/hmKNNECHs4kgsOmfQdVFPcr2aGOYpzsO+tBrFV03uoUKfrlSraDqawaZkNOK
         hh48YDctp2bdQsUNI6MC5XadN10p5mYKOr5RultgzSvsVVMvpKI5mtu4WQvyorL1Nlyd
         FtbNdDJqIIA6deJ9Y8+OCd43gAAtp2SM9uoxerWwxeXI/g3qbPMrJ1F125I08EMPAeRC
         fRsQ==
X-Forwarded-Encrypted: i=1; AL+hErHTjmsz2wKTEzdJWFPA9yfRoWpRg3D9vD7FkuDHvMJBqrZIdGzWaboitLpQpl4BpHiACNkLmBtwcKw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHAGkzUwgrGLR97D/f8LWzuSQguncjSHKtYN9TpPtI/XOn+285g
	DnZ19CMi7L5gSd/rIo5fRNrIHdt6TS3VYjtEze/TNKBL/9BETcbzjQThVGDLjCN0kNxPTTLdsP8
	CY1rjoSdFnFoc0MVAckQp9fUe42Sly5xQThxBcCddERP6SOBswsmRBc2Ko0bCVfeEzYiv
X-Gm-Gg: AZFdTZfl2TkzFE0WtCX0kPFLxUdMgY3tF1Hx8hj9zt4yRKA4EYxdoQYsZynZ6CLUc4D
	leR9mFMMBYlENht95BjN+ONDjEpSUAHv70PZDJRSk6+x+caLStoL8XrVvelMvdRi+tEy4ffL92h
	sM7LiYHz4Mz+bFDg7vEhBV5hAmH7hLfXNOPFXG7AmystWG6YTstXTPIkdmLhLUIFKzR0D+lIUis
	c+FFpSjQjjqtUJpBjrWnhtHBwGn55GlRqBOQxMCszr52VgwdiwAlXR1EnabRZC98sxSY7sIPRV2
	hKHguV7Fd1+BZLCi3ZTwUIyfV/uMXgkZYq27S6bN2DxwUQwpQGphgl9WtqLfVNRYMYFaygEx8iu
	6aTxtcXDcmPNkDKXJEuXs+0bedyjxGrAKrvO+6q9ovxVOguZWm29U7FjvKoQiBvs=
X-Received: by 2002:a05:6102:3590:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7db48fd430cmr3053164137.28.1796911105640;
        Thu, 10 Dec 2026 05:58:25 -0800 (PST)
X-Received: by 2002:a05:6102:3590:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7db48fd430cmr3053146137.28.1796911104950;
        Thu, 10 Dec 2026 05:58:24 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm12922186f8f.48.2026.12.10.05.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:58:23 -0800 (PST)
Date: Thu, 10 Dec 2026 14:58:23 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axqv_0fQC5YgAszJ@lore-desk>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
 <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
X-Proofpoint-GUID: adxZpomyL6tojr9WQ6M2DsK9NL6rZtzM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX7Xs75/Swc7iN
 yhFrRdEQ/G+4peBaO3tVt6q+dvV1ekFHoDnHPaq59jYsuz6DUHfykNBxrNtYX70OGEGZYctZUUM
 JARA8QyRQ2ew1GnzkxTqugQMXggq+bI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX9mGSkdHoiq7U
 IwEylDgr+xSzu1cV61YgmIgZiWeOXx14x+6kGv3RzRargBQxz3v8M7YdQeSqbUCBulBr/hyXNNn
 bfxENM82cPs/g5nJ+n0E55lmeZoUe42bqIFALJNoIdNgcSMNSpSzUH2OFil0Th2Ulm77I45Glto
 Ql7InEq9I161V3WwjmoRll+wofyvniO/hMVJTKERpU5y9IISoU5kle1S+h2xfaCSi8uI4sZ7fbS
 ii3MV1LWvRDPXdWmjqI8giUryCz/WTrjcKRWxux+/a/xp/myZBi8nw2VPuvvGv47cnEvr6nALCl
 /v20sAHtpLF1jqH/LxX5ZGAoD2i3crbe0Go1qVYPFBQYydHecsGbLVr7ZOhu3KJt/i6HdF4I+aQ
 IxoDCPwmhLEdOivcUvrmOaHktwj0B9OFE0MjxjtW1pCvimuhJ7NJpqxjkkDm5EdN4LzMYrvhAA1
 nTE6SJeiuLiPhnfe08g==
X-Proofpoint-ORIG-GUID: adxZpomyL6tojr9WQ6M2DsK9NL6rZtzM
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1ab002 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VBCbZAzkzsF2P-3qgzAA:9 a=CjuIK1q_8ugA:10 a=r_lcX_EY-ydctIWMi8sA:9
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_055827_923800_2CB64495 
X-CRM114-Status: GOOD (  29.08  )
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
Content-Type: multipart/mixed; boundary="===============3244959126958266152=="
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3244959126958266152==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="GNmxnQP3IKKlpTMj"
Content-Disposition: inline

--GNmxnQP3IKKlpTMj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Mohd,

just a nit inline. Addressing it:

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> The current initialization sequences use QMP v5 registers. Adding
> support for a new SerDes generation requires selecting its sequences by
> the compatible.
>=20
> Store the initial interface and per-rate initializer callbacks in match
> data. Check callback availability during validation. Select and invoke
> the matching initializer in a helper used by calibration, rejecting modes
> without an initializer before accessing registers. This also protects
> calibration invoked directly or through power-on.
>=20
> Populate the existing SGMII/1000BASE-X and 2500BASE-X initializers for
> SA8775P and retain SGMII as its initial interface. Register programming
> and readiness checks are unchanged.
>=20
> Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> v3: Directly call the matched init function instead of returning the
> function pointer; and just use the presence of matched init functions to
> validate the current submode.
> ---
>  drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 87 +++++++++++++++++++++++--=
------
>  1 file changed, 66 insertions(+), 21 deletions(-)
>=20
> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qual=
comm/phy-qcom-sgmii-eth.c
> index 196e9f057387..ca63e0f5e2ef 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> @@ -34,13 +34,48 @@ static const struct regulator_bulk_data qcom_dwmac_sg=
mii_phy_vregs[] =3D {
> =20
>  #define QCOM_SGMII_NUM_SUPPLIES		ARRAY_SIZE(qcom_dwmac_sgmii_phy_vregs)
> =20
> +struct qcom_dwmac_sgmii_phy_match_data {
> +	/* Initial interface used before the consumer selects a mode. */
> +	phy_interface_t interface;
> +	void (*init_1g)(struct regmap *regmap);
> +	void (*init_2p5g)(struct regmap *regmap);
> +};
> +
>  struct qcom_dwmac_sgmii_phy_data {
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data;
>  	struct regulator_bulk_data *vregs;
>  	struct regmap *regmap;
>  	struct clk *refclk;
>  	phy_interface_t interface;
>  };
> =20
> +static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *d=
ata)
> +{
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data =3D data->matc=
h_data;
> +	void (*init)(struct regmap *regmap);
> +
> +	switch (data->interface) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +		/* 1.25 Gbaud */
> +		init =3D match_data->init_1g;

nit: I guess is more readable to just do:

		if (!match_data->init_1g)
			return -EINVAL;

		match_data->init_1g(data->regmap);

> +		break;
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		/* 3.125 Gbaud */
> +		init =3D match_data->init_2p5g;

ditto.

> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	if (!init)
> +		return -EINVAL;
> +
> +	init(data->regmap);
> +
> +	return 0;
> +}
> +
>  static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
>  {
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
> @@ -231,20 +266,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct ph=
y *phy)
>  {
>  	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
>  	struct device *dev =3D phy->dev.parent;
> +	int ret;
> =20
> -	switch (data->interface) {
> -	case PHY_INTERFACE_MODE_SGMII:
> -	case PHY_INTERFACE_MODE_1000BASEX:
> -		/* 1.25Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
> -		break;
> -	case PHY_INTERFACE_MODE_2500BASEX:
> -		/* 3.125Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
> -		break;
> -	default:
> -		return -EINVAL;
> -	}
> +	ret =3D qcom_dwmac_sgmii_phy_init(data);
> +	if (ret)
> +		return ret;
> =20
>  	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
>  					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
> @@ -325,15 +351,21 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy=
 *phy, enum phy_mode mode,
>  					 int submode,
>  					 union phy_configure_opts *opts)
>  {
> +	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data =3D data->matc=
h_data;
> +
>  	if (mode !=3D PHY_MODE_ETHERNET)
>  		return -EINVAL;
> =20
> -	if (submode =3D=3D PHY_INTERFACE_MODE_SGMII ||
> -	    submode =3D=3D PHY_INTERFACE_MODE_1000BASEX ||
> -	    submode =3D=3D PHY_INTERFACE_MODE_2500BASEX)
> -		return 0;
> -
> -	return -EINVAL;
> +	switch (submode) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +		return match_data->init_1g ? 0 : -EINVAL;
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		return match_data->init_2p5g ? 0 : -EINVAL;
> +	default:
> +		return -EINVAL;
> +	}
>  }
> =20
>  static int qcom_dwmac_sgmii_phy_set_mode(struct phy *phy, enum phy_mode =
mode,
> @@ -385,7 +417,11 @@ static int qcom_dwmac_sgmii_phy_probe(struct platfor=
m_device *pdev)
>  	if (!data)
>  		return -ENOMEM;
> =20
> -	data->interface =3D PHY_INTERFACE_MODE_SGMII;
> +	data->match_data =3D device_get_match_data(dev);
> +	if (!data->match_data)
> +		return -EINVAL;
> +
> +	data->interface =3D data->match_data->interface;
> =20
>  	base =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(base))
> @@ -419,8 +455,17 @@ static int qcom_dwmac_sgmii_phy_probe(struct platfor=
m_device *pdev)
>  	return 0;
>  }
> =20
> +static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data =
=3D {
> +	.interface =3D PHY_INTERFACE_MODE_SGMII,
> +	.init_1g =3D qcom_dwmac_sgmii_phy_init_v5_1g,
> +	.init_2p5g =3D qcom_dwmac_sgmii_phy_init_v5_2p5g,
> +};
> +
>  static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] =3D {
> -	{ .compatible =3D "qcom,sa8775p-dwmac-sgmii-phy" },
> +	{
> +		.compatible =3D "qcom,sa8775p-dwmac-sgmii-phy",
> +		.data =3D &sa8775p_match_data,
> +	},
>  	{ },
>  };
>  MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_of_match);
>=20
> --=20
> 2.34.1
>=20

--GNmxnQP3IKKlpTMj
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxqv/wAKCRA6cBh0uS2t
rLe+AP9sL+xej8FRYOfz1m+DJDd74MUHEzStJBoWFRAkl3mzlgD6AzXjPWSu/S7s
5Tc0QZbwdWtydBOZ76bxUWLl9zRregk=
=bW4l
-----END PGP SIGNATURE-----

--GNmxnQP3IKKlpTMj--


--===============3244959126958266152==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

--===============3244959126958266152==--

