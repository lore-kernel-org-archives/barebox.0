Delivery-date: Tue, 01 Dec 2026 12:55:22 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYMSA-005Chk-2A
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 12:55:22 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 1BA28200883
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 12:55:18 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Wn45kl6P;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bqx9krSn;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126118;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=DuGK9a75yHnteG5OkshxVizhXbdjTSOXUkPj1QHPRts=;
	b=HOG98n22EK3hHTscJyGMINdjcH9/5YeB2cXxnTXUNNtr0y/m7QFLKaNGLHIL/OoK60EkrA
	d/Zvgg0ZENgA4+Y2FTnitdv3l9ES0AsA2vs10RWHyVSueHr7iL2UhaHuSiB7rfSJltm2DY
	3TJGPIc4gRcajIbKhT7P+0UfrEmXY4N/EUYHPEPqy6awT8Ct2vDrvieSS+3+z2TCTr0GlK
	X/b2aWH8+CzNj6SiSoNaAhVPoGmmPU2gfd+ItU36LxfkMThthrYOR5zFhEovrn3GL8MCPS
	an+9thJ8rZIWFopTSqNGLHCmpWcolJn+CyfbpY/NXHbkHJTKPh+zAcOfwBbHhQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Wn45kl6P;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bqx9krSn;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126118; a=rsa-sha256;
	cv=none;
	b=TRrrNgO19ve4QSYEIiV43++IZ8FN6kYGgr++NO6WU/zaflDfRmH9YcG7f9fRqtkn4RQbFW
	ocUEZEv1LuGSiGWiYdkiCAbrIPqMDPHizW+5e3J0PG7K3JXXNY1yTtNQWe+afOFZ00XTAD
	aiClxna2QTBdd4kUrab2VQbkHT3a//boOretKnfsKWz38rviA60/Jn5xNq+IQnSmLDpCK9
	4NsjCXNyONiIBQeKo61ZHke0V4Lw2ikUCfE0XyhAj+ND9SJmhnZ0+VvRtZLk0OuMx8q/Fi
	3sFvrmcucR3o/hjxEDHtUC59c0nWnpz9GyUv2anx3pegCRQFCF/lcc6oC6YTBQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DuGK9a75yHnteG5OkshxVizhXbdjTSOXUkPj1QHPRts=; b=Wn45kl6PuyStfy1tfcSeoiFkBl
	NsNAfDFkE3HB260Hhi1Qw6gfC3k4V6O+rmXFPjnzzbu+Vd+JOtrXpla+OA6nzYER4Wtxel2RA8l0Q
	n216lajQgMk4cYbTAfnhGHwPDFJpJTd8Q8WIYqTq1sfITIt0EpDWK5l7mN1Lxy9sYwtX+fC0+m58G
	M3cK4EEOpP2vwlPTAR9yrQwnen2kW1YiE06opaRuX6yN6MnfyTGCyP9c8TnXcNIZIp0Td2eXxhNGq
	bnQxgYf7CiJ9GxqhBWGGgrntHL7pPTnDmTfY9A5Y6my3kTRXk6szGVqvwu4IJZh5f3O2ELA9dcokR
	Ww5YfAcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMR1-00000007fQt-3xAc;
	Tue, 01 Dec 2026 11:54:11 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQy-00000007fNq-3hR8
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 11:54:10 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2061666866b.2
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 03:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126047; x=1796730847; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DuGK9a75yHnteG5OkshxVizhXbdjTSOXUkPj1QHPRts=;
        b=bqx9krSn0WFhyQR3XxTxtFM4lYyM8t4q0RNnmaQnYsBXsQSuwjVMIEOSc4CLP4m9ar
         cxzBCzIsyVAOoxwQNK6OpbTuI0nBDA1B4laoGnYSPg0WTdkb+q3WfgSaszUyD3P7Tzqc
         cT2KB7OhaWiO7IMSKJCZ2M7vHALIHZ/ZWSJg+4X0LJ1rYm3vrDqx52iXNEBHX5gUPwwH
         ZxWZJsFwazS7sfqB+Iv/UwcbhlITtMsAj4M0Daun+eXdTtA8gM4/iLkxgRc5be9PrJol
         IKBEq+ehBplLO323Ynh+qtFYthJceKsLWC68Adis0ByBBmKPniRx3FHdCJw9xG24Y97N
         pyAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126047; x=1796730847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuGK9a75yHnteG5OkshxVizhXbdjTSOXUkPj1QHPRts=;
        b=oZYKSjoey9F0sJWg1Q5UjXl9bYhlh5oZ//twhMTnjn5TOBdB0uoRgpDUeNQ7EE50j1
         PjltqGtYpb9EMlI/2uOmfGdaCyNtP+F27oYS6xoxnrMugFaxXIhdPiFWaAmMHmp6iaX+
         W23Fur15BasXUmmEnzxjX66jAQgHhAlxbuz6jeQ1bnB2Z1l0dkWm5gbLVhVr13H+XCDu
         KOFI3LAOkagXzncXu1tmkGI5M2szRLTqy3ALBDEOxr1fp/IEW4Numhh5PY5u0E1KKZae
         SGMZ3eSm1gyXaNsmULpba5tuOK3B0jbDlH44fzIHj9OJNuVS0RMgYpwPdBxZ7R7FU0WV
         /9mw==
X-Gm-Message-State: APuU4Z8RVAfaYNp0j+bIJgHEpGMS4Lc1ZrFGlM62p4phDv0GKKn1xe9U
	M2v83ZMA7+QcEHiLi6w+jYOuKovNVGx/yVbOBr/AcvNcXCi2XcRun86R95N3iqPJ
X-Gm-Gg: AZFdTZcvEUePoho9ztjxKJ+pMvHNkV7tKd9kIa6P0V4HVjRnUOMeFKiwcUXHdiKyIEP
	IJoJzlXy1rPadsm3+0D5yEt3cN9EfUFq0tGs3HNfQmidIVO6Nj3M8mnzxbZ8xsNcFh7Z+EOPaMK
	1ZrQIR2Yo0vKpzRhSmd8Xf1vd0/3PNnQD394/UEf8BCr1JDHZj7pXCkEHLSGAo09B7bKPSNiqad
	9+o4jfHnAbeJcLcvow0HM7m/21TCh19+FLLXcicOofl9slYcFXwc4kUf36lyDgXWrONGfBU5ReH
	e/AkHiTx0RyOPVHr39/Fw18heKUGvkdY+emkGa/cD1IbP4TtoxjnIiMSVAzLqgYM2K0ddgK27Yw
	Yryv0VxTrbT62nwK0zuIHvfEYF/dKrEDQ9lVSSdlcN8v7r36TnaC8AW0z8IvxN/E1S6L1eGfAaS
	/weVmhJLYsbV4xOcgRM83PXlMBHlZ50CPYxVuThmSD/D//Gilgd8btyxUzFlU9yV8H7EgfiHDUa
	pU5eydNQgACuAMqGlIvmc9o7zRqROna2EKK9J4hk6vJSyv/1JvTsjOgM6Nuk4emnghDld5WyKng
	Wkj4IzQKkwrRJuITXCeLCmsIuQYy3x6P+w==
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c513aacd82cmr3024816866b.10.1796126046755;
        Tue, 01 Dec 2026 03:54:06 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae67bd3sm1243331866b.27.2026.12.01.03.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:54:06 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] mci: Kconfig: MCI_ARASAN needs COMMON_CLK
Date: Tue,  1 Dec 2026 14:54:02 +0300
Message-ID: <20261201115402.984975-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_035408_931122_E52CF504 
X-CRM114-Status: UNSURE (   8.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The Arasan SDHCI driver registers clocks via the common clock
    framework and embeds struct clk_hw and struct clk_ops in its host data. Both
    types are only defined with CONFIG_COMMON_CLK, so building th [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:630 listed in]
                             [list.dnswl.org]
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Stat-Signature: ahfe73sz3iuta5cap5np4hi7zbndites
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::630:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 1BA28200883

The Arasan SDHCI driver registers clocks via the common clock framework
and embeds struct clk_hw and struct clk_ops in its host data. Both types
are only defined with CONFIG_COMMON_CLK, so building the driver without
it fails to compile:

  drivers/mci/arasan-sdhci.c:151:20: error: invalid use of undefined type
  'struct clk_hw'

All boards that currently enable MCI_ARASAN select COMMON_CLK, so make
the dependency explicit instead of relying on that.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/mci/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mci/Kconfig b/drivers/mci/Kconfig
index eebf85db9f..7b88672c9d 100644
--- a/drivers/mci/Kconfig
+++ b/drivers/mci/Kconfig
@@ -234,6 +234,7 @@ config MCI_TEGRA
 
 config MCI_ARASAN
 	bool "Arasan SDHCI Controller"
+	depends on COMMON_CLK
 	select MCI_SDHCI
 	help
 	  Enable this to support SD and MMC card read/write on systems with
-- 
2.54.0



