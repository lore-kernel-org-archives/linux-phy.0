Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFDF606A331
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZX4R2LYs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODDbPcIN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwi3UyMW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iF6WbbYv4DeXAMyy8iop0qrvYo9SQ8MdPt/Yt2MY+Lc=; b=ZX4R2LYszvlYUTfdBCvmBN98rj
	bHFCoM57FiEr2e67F0BZG2YvA0oQsJv4N/s/6ojedujpNOhOu3t6CSEUWF/YDqTSqKNVtzH012S3l
	AbXQIfbFHZF0mxX9iJGkNVTkvZPFflm43yQBIaykZB43bFGM+Df/bnuogxWmFbSti5BR918y0COnF
	TyK7NZyaS9ZMMlg3JIfQcrOY1nuCiM/e9yo/9ZqoIbDhM4XQ10Nlr7Q4oXVUJdKdg8t/K/Z1mpqBR
	4TRiXVMdDJCbssmlb8wa+lPBCUcpO2Xzcpkf6vQi7OYEmdX3c9FsFbx+aFXHFCZ/0vGHvvdmeBQVG
	UBxUvSDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbejg-0000000FNBa-0JeR;
	Thu, 10 Dec 2026 14:03:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbejc-0000000FN9C-3TvT
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:03:02 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9sGwd3562734
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 14:03:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AsO+uTR0eSy8C3PnoF7OuuNo
	3bcwwO7KUuD9EsyK1cQ=; b=ODDbPcIN9urX40oFQMBImHNczwS8DM7WiJdXMVzG
	rHmsoDHDu4XpCjhlgTqAccyIUWEfZqAk7QLMA/HhYIB9lLKxJpcVmtCNGeOPDkYl
	0NrJPU0XdD/5xjwbvsLr9LLLaUq2FFnHCDFsM8ZYSW/AYFQGZIMEniH2+8si1DcF
	4tlE//MGXgZwdYHojEQ3oRAZFdXUCQe2vkl+CdCA90r4MHAfzmNXAWM8A89L7y6l
	e39XT4iwHIkf3SPoqEpsTAkUbCvsWRW2e/aadLqYqOF7NxnUoWOsRlXZDC3I+RH/
	E60zVGpuKBl2eqDAxaGAur3giQ6AOmP9qmxTZj7L4htuMA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpuncq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 14:03:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso988199b3a.3
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911380; x=1797516180; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AsO+uTR0eSy8C3PnoF7OuuNo3bcwwO7KUuD9EsyK1cQ=;
        b=Xwi3UyMW1VwlDWxpdCDUSNlP8zIh+RJDcvDxHbLWWZgMpdSzTBa2TMZQMEujMujCIo
         bh3f43Z7Ei35dTS0DPaKYD+Ahi6Pz1EVQ6fC8jZ8gpA6yo+x+T8Sq+uH7uC+gcjOKBWL
         dLVlQdvGwzLAkmCSich/44qyJgEPc76iTwBDl/IY/kh0g0yz+ivimRsdu3KCmfJ8WLfB
         3+iLugNHr/S/5GHEgUGckI8Jn1rP6nvFnkicSRYDGcTW6u67sGI7/V8x/gT67or//HCH
         Wi/NpJbItQuyR3jEKNpScs/GBzUATWwXy1lBzmgq8CrsEYw93nr7AjabarX/imcJk6VY
         /8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911380; x=1797516180;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AsO+uTR0eSy8C3PnoF7OuuNo3bcwwO7KUuD9EsyK1cQ=;
        b=qPa+VuJv/H7I6tq3k2x9Dc48PjMjgNoUh54+/jh7FS3zbo3M5IYxBwmEtl/QHwsMlz
         JfmOUb4bFz5zGr1kHTfTWt7WEOHb39JoChSZt19gCVOCWc0uttxlv5my2v0A/vyfss/M
         /6ClnHgJIYaprkJe3Wvs6fLUnWKg3XiRtMncwtn1ZHbxgxH9U8R84mTVvdcEp8rt+MKa
         mgrGYEH2OHJ16kuTmP6k9xxObXeeI8eYWPt9wPki8dFJ/8NZnARD1mt4JLrLmnpcaY6f
         z8xS6nzpvkbJdfyMI1CQAK9NUKgF4H+YY/AgEQRR2w4cFtd/8e0lp4Q16+j/hi/hnJxU
         Smjw==
X-Forwarded-Encrypted: i=1; AL+hErEEgtbu08aRrAh6qNoE3T8Uu2M6Ba82mGh3uTFHZyNzl1wcXlBumI245WcpY2bIyHdyhXE+Bsl8mko=@lists.infradead.org
X-Gm-Message-State: AB4q+uHmuJVYWtH9Kc83yLKe0KLAERkFIwJTkPVzue241EDDPIIdm7EW
	KvdAZaIOeLSMv9mjidKZU98dRikA3WkWCpQQ9wDbZBgaTF+7aRcbMWO2t4MJROXF2/50cj6s6MB
	CMzDB2u5EZWvOn6iykcxvGzE/LGQWrHFsrSXXgcWhMVpxkXKsYIZO7btZKxLXWMWL/i0N
X-Gm-Gg: AZFdTZdoFkBw68jQnXzlle1uRfwGvhgRVWJrN5xk7Q8MPvVcI6s4HANlDKV/v3z3Knl
	ZxkN/eyb4El5hheEG1Jk6U+6zZf3i6047FEKZG9wQsNgMa//3cWXwQzj1LCS4sjWQuqH7wMn2+0
	bvdHSmm/YT5N2UrXAleGDSQPgsEyc8d34/l6G8cg+6ckl2qNXRhCdChAwxGXwmOxN+c+07J/ah5
	okf9rBnBeXe/XbqmDGWkachfZWrPWBkcrXmbKUzJi8FLI4KfTu/D2lTQdt3DnfkTkjZkfTIfriQ
	bV3QHSfnrUQPNO9wGQ0Mis/x12mSPJEO89c4BUjD4egUKdLV95pteIORTtoWuJZetah1cUuDdl5
	aczLGn9c8Xui5nd6zgq0pYq8wFQJwTbtdwQEBXRIIZawDBbP0e0l4N+kmxLvxQZk=
X-Received: by 2002:a17:90b:2d8d:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b86f393c47mr6459115a91.36.1796911378289;
        Thu, 10 Dec 2026 06:02:58 -0800 (PST)
X-Received: by 2002:a17:90b:2d8d:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b86f393c47mr6459071a91.36.1796911377715;
        Thu, 10 Dec 2026 06:02:57 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm4212060a91.13.2026.12.10.06.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:02:57 -0800 (PST)
Date: Thu, 10 Dec 2026 19:32:51 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axqxCzW3F01IUn26@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
 <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
 <axqv_0fQC5YgAszJ@lore-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axqv_0fQC5YgAszJ@lore-desk>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX6FIN8xfiUJ1+
 4SL4oUAxQK2AiIsGDncR/rJ4NPjOwWSwSdglTjL4FXPHbxfEgFIifYkg04UO0KXgJ7GMZHYKt71
 GuIIVWOeX2mZHRndUCUHChyj8JWFuE4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXxFrVn36NoDoA
 A3FAV2as/fRKF6NSLJGjGqT3fEaDM+o9NNmT3x+Xx9DmaLB4DiewEQkgD2emw7732Iy/vJltgex
 LwfxyfGcPxXCm9jYumvEuVQD7/AtR0Od4c8x4YsuNoYtAdJ72miuALb7Vx9wy3mXhxdzGsfprNT
 l40emOdyQMgwiHyFRgsn87u/NwAKhZGQVS44f1qaQ/Et+4YP9GszUPkMaEMfsmuxhD7EV9cWrCI
 LN+nY334Udv8Ety7V1blZNcckUj7DkMn3o1Il9YowKtGKK/fTw3gbzTIqe7et3W3soHqGVgF9L+
 FglUT4SP2zhshh48neutReOSHI+iOZB1s6kLD9nvj9my7WAD2CgtUbS4VvCy/jf4rnXfNVR10Jl
 Vr9FZ+Vk3P/NG3ItDnkrv4OT2EWras9TFoNmMBHwO6qfDwQIe2qLYuaaM/Pm6ktR7kqh4GjrimH
 AUaIFLoW8uIlRH68Ydg==
X-Proofpoint-ORIG-GUID: dwkfTNwrcSK5LCNjXkgYbEkEb8slxSAZ
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1ab114 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=aHmkatGouPaHYk3_CM0A:9 a=CjuIK1q_8ugA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: dwkfTNwrcSK5LCNjXkgYbEkEb8slxSAZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060300_885411_0279E617 
X-CRM114-Status: GOOD (  14.93  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:58:23PM +0100, Lorenzo Bianconi wrote:
> Hi Mohd,
> 
> just a nit inline. Addressing it:
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> 
> > +static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
> > +{
> > +	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
> > +	void (*init)(struct regmap *regmap);
> > +
> > +	switch (data->interface) {
> > +	case PHY_INTERFACE_MODE_SGMII:
> > +	case PHY_INTERFACE_MODE_1000BASEX:
> > +		/* 1.25 Gbaud */
> > +		init = match_data->init_1g;
> 
> nit: I guess is more readable to just do:
> 
> 		if (!match_data->init_1g)
> 			return -EINVAL;
> 
> 		match_data->init_1g(data->regmap);
> 
> > +		break;

I had done this initially but I didn't like having an if statement below
a switch-case. But I don't really have a strong preference here, I will
update the patch to match what you have recommended.

Thank you for the review.

	Ayaan

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
