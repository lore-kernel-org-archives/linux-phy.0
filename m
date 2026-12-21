Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820D1606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 04:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0dGc++44;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FeR/uDAw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zUCqrULeTRzKqho1UiUrmfku4U4Gg4peosLBPj0r38E=; b=0dGc++441THGbUyK9IA5UedjUg
	e8fyhXeEbkwLEC0CoROxMSc+nwX0iA7OPhXJxNrDMU1+H0v1sW2TpSU+ljGNupJdYhAVTFUPcpU98
	TULTMMnaJLNj4XLWQqdB9bCk/AWy2ySiNPSdoE5pfiFtj8FMxHFewmcMyoH8RZSsTNgTAcRNZgxpk
	4tmZtbJMFz2S1Ipx17PzwEQr2dutr5gwm5M8OYajOOfhMiEIDYYGDO9wbYr1FUeMsWp2S9pwpLCkS
	t8p3bdifqtH3Q6++jUmyOzCuNjiG4twbPv1a+oBDFwYW1p2qd43IRWiKa+qZNwPP6H4HsOKo5L4MD
	DLyw2fEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVTO-00000007BIW-0GP9;
	Mon, 21 Dec 2026 04:58:10 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVTJ-00000007BHp-2zV8
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 04:58:07 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38ac0618b8fso880711eec.1
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=FeR/uDAw5fgs8WOu+scwEbZk1NBIwjmYipEVuYhgMKfCaRHT5XiMG5YKBweCh7Txkk
         vgoztGKnT/7asA7lO3ekDYlNE4vuvwaZRHrUDhFWCpKjn+Z3bU0wUhKnIKB2SSz604Hu
         wJ716fTB7SZtbSyWDTJyCmeBWfzrL1/PGzYX2cjsu6LjiYZdKQncLSJ/p/AqKv1i1Kyz
         FBBR5/fky47bD+zmNzPZh9ejb9bfoS6HrM/wSmubsldUOfWcA0O47vwprG4zQ6OPggQV
         Zez4pBD5oxDKKSggZT7PBseGKvkXHlgOzPpBxE5iTYpNEaSpI452Y8uUWx2jworJ5uvX
         mHkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=cdJy87pRMaijtbMJw+KADgrfi0cl8jAsi0oYIAMTGl3ba2gFBsNv4pKEzonrU/cmom
         Xx6df3ZrOIrAuQn5RZ1cp2hBpxf/GP2eWckH4qxLyvIbDdlQyh8+mjVMquyHYRDcWoW0
         +tJkEU6RvhZO/i4S19YcOsc3diD0Kaqj7i0gN7NXs1/r1fXaMbYh1azuVxI4Jg7z6Nr7
         vB261+VL326gqLofe5oiX6cWJXAJGXOHH+UH1Y4MWlG5b4j2zOFZfli9ieDQyT8VV4pg
         28T1fWvw6UJ6FmFKHmvEJY+EgTQb9AyrHdbd7bbGeK7ldKNOSCxM1iLGsSFzTrQ3jMrA
         8WUw==
X-Forwarded-Encrypted: i=1; AL+hErGqa2kZxOI8Snd0V4+EMSp8Zyv/2E+iMHX8j+v3D+BkaZvsJI/4HrsdVTLy+S5tC3z72/NmCfYNUS4=@lists.infradead.org
X-Gm-Message-State: AB4q+uE4XW64I2gYz6YgAxFwzgDBo1+mD43yIQlJh40DJx0KfVCNoQbv
	XI1N0MFqMqkJNQ7NWqHHrkvjLmGdJdhA8+WOdNwFp2khXD4eGPWBuVimI+sofexZWng=
X-Gm-Gg: AZFdTZcLksml3FIDoX7rKT88pOO1+RFyH/hmK1ty9Vva5hHpOGmGFUCNhSk/wDoVjQh
	TkZdskgt9XHhy6fm69sMnUw6uonnLL3IJx4e9LhlJSA8IUs7Csn0/nTieRxepQzex9NsjXYY6GZ
	bul6aLMurhRW9nSzpnlPoURbJO3Pjm3S8OxMOkMmcCLlV13fQ06m6br1s14tQMoYyKBkrQRdvv0
	js4r+kfFD+5GDjSgxLI6jcIUIT083iSxVm3HiUcwtganNcX82HP3gH66fwPT3vZGO2S1zGGWINk
	EqBAaa9CqJ6YV22kxQgLVoVOarUkTdkvqj9/yCxy/4a0cnWSY62yxZsescfzaWr20ouyvCVdwbr
	dDr+ovwO2eeJGavJ1zmIToAk4AOK5UeCTEh6v8cGyHOk7lNu/bEWPbixPyhUkCL94oGGg6k5lfQ
	2LGwS2w8oSzsEfzKc/XIQoBa0YzMJrWzlV1Uvo8T6UNdDxRzADiZ+T+dmUXCv0CQj8lcHSOsY8M
	ZGoaacMnMq4cs8qL2ww6YXUhcrktkdDLsb9Eei7Eraao/e53sJV/H6BaqlJBopJWWfbZIHDOX48
	Y3IO8iLqe3uYmS7zwWkK42SAgpcGtx4Oivb2Griolmwj89GE5qHk
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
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
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_205805_760497_D6B5F64F 
X-CRM114-Status: GOOD (  10.28  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
