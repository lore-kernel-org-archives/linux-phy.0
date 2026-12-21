Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174F260B375B
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=irSpInhU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bEAUd93nLWq7L6oFh2URBdc3i5Ca/WgzxYzFaEI5AkY=; b=irSpInhUF3z7H//1yUfrtt513B
	3RBPefw98AbwG/o56Qd8sp4l2eCRbIRguWWztWer6aRIs95QOTHuSwC2RC2PYC6ZYyiFL412hILbr
	M8G9yjorMHT+CCbsU+qvbEWLmSnnq6XeBDzGezSbl2vxsdijDkJ81ygKRXY81tpLUlt/68X9vC6nm
	1Bdcy7wpmBMjTColT2mJWMCKlfEbyxusf5KvjflMj3cbca9LEHE5V039qoa6t1ElpBuLQxIkJWz71
	UfjOsiof2h7dU7dYaz2i6YcrzotrzrushwBC9TEONByN/rw0buLXRMlnx8j9G5caR24Ho7ukcJgeJ
	JaA5qkkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhKI-00000008lHd-2lQW;
	Mon, 21 Dec 2026 17:37:34 +0000
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhKD-00000008lF2-2xTl
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 17:37:33 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2273338f8f.1
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 09:37:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874648; x=1798479448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=Rs1iCZDPNkzVsVJhJNTmAccsUc5xx1xg07OowEGH58llSy6zWknBin8uyeIwNZ2m1O
         dvsx/ci08Pa+nEgGIY3DKVAmo/l+Cif1hfLJNJ8gQF1Bc4MOXLQeYk7Ac84buGc3sh/A
         1l0bi2pKS+UUpMNZQTXf/19rp7Mu43kt/5WN62aiqDEbUlLQgQTcDN/8gAaktxTI92wg
         8iRwOftVWVM8Dp5Nhi1qF0aArbZPoLLroOkiEtDveajgW9bHgzFS/7jINCNsT7riSwak
         BVpXLi7jV/++mHXTbGutkJlKccKEqASj++8lUH6reK22wMWD5/Sy35tFdTgtd5hYg4Fh
         S9iw==
X-Forwarded-Encrypted: i=1; AL+hErHrIX/FQNUOnsplfKk3dJBrx74NhN9BuihfSA/aN7wSqgzGZT6rmPX8D0c90Hwys08Gr/SAxVBmQXw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHfPwpZf17LMWCh3mmdlDnL/vkclMS9sb9hX0eb8i2MVQ9OCUWz
	Dwb1lkIHpK5f5TAnA6XSaIwAHIfBcycesJYt9C5jsLkKEHsX2K/zuevZ
X-Gm-Gg: AZFdTZfJVNlgojjXAIk2+Ldt3GWK98Jh6nxIR7eQJ149varhE2G7BFch+8pLC19EYmI
	nQ+G8PmvFPJ1R4ApJK4VFltQh/DyNWd5L81myONixwxHnVM04ceWuGE9ZxKGSyyGFG5RIl8s0fT
	rX+0Z5FvASvnDNKBU96BEA6kBnlODQY7BR28YsKknNtWYCgPk+FQD0Nznueu/Y9beolpM2rgKZ3
	lUMlTmFKWfooVMwG7kTVTESk3u6+oDNL4jqY9dbuwZHk053cCfCPYbVrRCjCC2CV6V7xYq9DHKe
	n/Z5XuoUXmDARiYBnZYTfNiBVH9sf/nIGsPCLJlidbvBWDrBWoJSgzpBbEIw0LkMNhXw9u4suV6
	1pa/FRNeZ3MR69daV2SpJOfx6xOKKq5/mogkHL8CGfFniWcam+4fDQNn2uronVfcdaboPAHGXra
	7qdaLWtjD97kvLFS7C6/+mpF4oyfl/iHdrQ//8BbIBqtl33C60xLUu4Amj+VwZQCoP0aQhIt9Lp
	HqeO3wwzML5PmqyaQOsMLTVMtQno+VETEOBuzavihsOG5AId9uC4bZxqDwLpWHDU4qvMr2UDrNf
	NDf+m2eQPBwx0JVTbVfy2U3Cm7+Xh3FshYbfD865uO5eNqXkFBxGVUYfDxnarnuqc6T/w+CawXP
	udfopxYUyFk1RBqcuYGYyRDAcRRdBd/Yu4CTJ44LrnyQ7ZLhjryNacyknrewioL9B7F4=
X-Received: by 2002:adf:e00d:0:20b0:4ef:f30b:7d8a with SMTP id ffacd0b85a97d-4eff30b7fd9mr2671025f8f.44.1797874647519;
        Mon, 21 Dec 2026 09:37:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18915545f8f.8.2026.12.21.09.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:26 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:37:24 +0000
Message-ID: <20261221173724.340681-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_093729_757614_958C3DD5 
X-CRM114-Status: GOOD (  16.53  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
