Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AC7606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZjsX9kFX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9x6CY50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r1wGJ5UHlDBBZ5B73GCPAm8RA7tty6fWEs8/KOA2tIw=; b=ZjsX9kFXJv3ydUU9rp0YpjH/2F
	V5zBugsfe4LzbCtyQGk24C+vqZ97ng9DDaWvIxzzZujIBkifHQAdVGPXdt4apRYw0LhHrB0aEoM0g
	JoioW3T/2R0JS2MBjALOnQ5G/YhHFAiZ+kn1u5BnXOcWNwifCqcO7a4CVczYEgw6QiNFxOmn4VgnC
	WTVhyTH3Y2gyu+AOeCccgmKoopIbMACQQz0PG+egheiO/DWpwhU0fCi+rsw/1lVdycfM+SK9CP9kr
	FbLaHzugfAAeYEqwH+cjSKH4WJGnf3vxA0LNj8DPtCgqNr0WLo1HdMwN3OeLWJaSjkRmXSVEPVL7v
	9jhX46BA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0ET-00000000kyG-0Q7b;
	Fri, 11 Dec 2026 13:00:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0ER-00000000kxl-0fRy
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:00:16 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCpS3115222
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yU1RuYheJ+2iWw4kvpHS/lls
	WvbpYQuUGQNLHSlqTDQ=; b=TixmDXY8a6u/Pm7xL/JMnYHWpztqTAyfl1mpkHXZ
	jCo3iBNYY5DNjY+k9qMPktw7sMxpGnx7sTQfRE7lnncr58fFkpbGP0ICQV1y9ZSN
	cwhRJa0DXmq1k+5e9j9a/fjG0KXzYUdngIKGYrIkIKrmRc+yF+37eIenXsXJw25O
	hXtRoZcsgHv6rMtyqQLaR0KZjSoFJ3yR6vyYlXR1N0HsTJRFSToB2Qw2bZGeB5ut
	E+11CCCvr3eehiuKPVM4PbPyAgx9vMOKOaKBNc/jaiLgz6Ex8pfGW00FeYv4+Zlj
	D5cVP2B/skZBOFf9pmHxHkrFWbgws963zKSrr5Ba6jqKPA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk2an-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:00:14 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d32f54d21so14627901cf.2
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994013; x=1797598813; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=d9x6CY50CN9w8lt0CiW9cZyRIoPwST9vtVJpz3UwfIb9Z3u9zJarAG1yZtvd+/29LQ
         5uD5ePHiuN/oJx1mROno1sSXtRuuyW/xdkbonosQAaqxtpmsG7fu2kYIssQxde50yCGe
         vccHiTqZYq17DZ3JZWbm7JXiNpqsgV676kZ1s9JiZ5T8ACeoLOP77RZM3TQ0jS3FoEMR
         1CM1xjsTiuvuwRxR2CqOqUPi8XGs/8nnm0dO7AWa+/jjfvcf7/VBu24FHHWr1aWuS8M0
         95qARbztvmOgUdmZEalNA4TaU73R+mr+azaNWjF1iL0rK3uM+9aJZWr3NLH9x06gE8fZ
         GjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994013; x=1797598813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=S46nZIeH15pYsRo8tiAVNSFkUJru/+CKB2AUG9kKe7f5TcThgZ1BUD8Dalhzgtjqz1
         pElF+TpQIYEvGZ12P4QStFoZj3iuvaH18igj+usMQxJ/wslQlS+3hDdxTZ9nf3oj4rcG
         s6lQaaSQzQ6fdF03jjVKHfdJQbEFgTxrGclSuhBFPPFTK3rQBEM4bi7Hts1NKXAzbQkQ
         NfTDU28DDQArFA5v+638FSSC+Xa2LAou0BsqTW8U2zypJ/Gu8qwsDvcwx+G7aMlorCwv
         DtGsc3Q5gQJVeNNno4gdf1Pyq3Xo7da7idQo38Br+zrhnqPvKiTMYFMFPKXKfJzBE+w9
         1zOg==
X-Forwarded-Encrypted: i=1; AL+hErEG31Yp1dPs2aHQC9C2H4X586Rvv5gLnzkMIup3kzQs5f/Qk5KJ0KjGoQxj/X3aJeUytyBK/lQVJ9A=@lists.infradead.org
X-Gm-Message-State: APuU4Z9BkkJqSTXgsB+lg5eAGloU1lAqrRRaBAFRz+/cUWkshNm+WDkt
	kdk/UOyz6Zt3YJui7qGgHLZSk339EnYWKmnPZKC02ivc6udVKG/vUJDWrU9pM1RWJ55L9BBQkzD
	Jf/uj5toxS1t3RTax6o7ffHDCaUMVvxyZcHzJKD7iXTilYZMaOzpxi+U3zgW+hQQt01Ba
X-Gm-Gg: AZFdTZc4Rb6w2HBOZ+Zd6ze8F63HM/bMjP+ZIg9dCWZHzg0TiRHbJ4RU1sdZgIeOnF4
	VBLdg4lb8X39Dh79nTWvJMxkZH/Cvci1GgnTr85KmGKLEZTPms35+kA79k0C+TnwlRd0IyBKYi2
	+2MKzwmIfHy9fB9XOzHBDkKt3rS3ZWD2c4AgO62gHvzfdtPk8X1vca/v0dRDvNN4bVEOMDa51ts
	ujjfKhfmnH3FD9pwhRYWcz/ZAIRy6YfyKKGfF6WeZuMulA3827V2cDANE98PqCmQOg/awTI6Qlk
	yNAYOUISO+sr/EJ/vHJqHEpQUTCDSZCmIM5gHBTuN5N7GP9lscjjZYkUHHA+xNuAdQENY9AA1GJ
	EkWcEPaNy1zPjGrXduYYvhif2MuiD1Ak/KT08Q1qyHB35NBurOWC/DiOhZmeQu8SURhrfuRejGg
	==
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41363031cf.28.1796994012929;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41362131cf.28.1796994012165;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm50479195e9.2.2026.12.11.05.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:11 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
Message-ID: <tqi2xv2udhnlmbxzi47ioruaj4rxb47ztdo5a27qnoghxr2yij@2j5vomokcz7z>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXzy2RdbTtCP+g
 QDigHioOXglr9ObBUkhUliW5FMz4nA2N+YOVJ8a0iozQy7JvL9zh0dKEcL3VW2uWbsASlShI+oJ
 MKSn096SY0oE4qVPVYTTVtCPKPmd8DVP9iN7DQZN6U34UOIZmuCRw9B6CY6OCpNGKk/4lI/HPGI
 Sq/5V8cdurQfsSZF+ABd1rDxgWySqBpmSpeQPcETh0ycjnA9YnHFWe7ygLV2sPHJ+n5IYCqmBbV
 9vGwrX9mQOemQiDN+YKCS23Y/8COJ6L3uPSaBijzzQNpUHdhQdAZSdWk0k23K1q1zdP465x0j09
 DZ8KwC/lJ/wQKCOP2YfBVKKDED0vZi+A7HtXzWRnmNj0y5ctXDjNUn5oW+oeOII6wfnbY9VprkQ
 7eUMeBbQTVyf1JChf/3dwnaNC3fnRslwMKRWYbM7QGdgVlBmzI3GNmTptdU6Vawi8fKEFIR2OF3
 PGtsPti+V7vgHq2BJ9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5BMpUIvUNQkN
 qQA5/NjCj9fZSQnB0Xm5QGYAr/2ATAiV7KxYF6fGLxck7Zr2Riu/naSWYpklUVM8ME8gSFyfTkE
 +bcF9+cIu07wymEdEaYRBCM4DITeNWo=
X-Proofpoint-ORIG-GUID: bUClpmJg4f2tY24pQ9eydjB5JEgOUQ3o
X-Proofpoint-GUID: bUClpmJg4f2tY24pQ9eydjB5JEgOUQ3o
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bf3de cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=dEph2ci-mBKv4lsaEXkA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_050015_314202_351FEBF9 
X-CRM114-Status: GOOD (  10.35  )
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

On 26-12-08 09:15:56, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
